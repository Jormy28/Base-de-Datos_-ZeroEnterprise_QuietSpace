// ============================================================================
// 4.4.2 Consultas para la base de datos no relacional (MongoDB - QuietSpace2026)
// ============================================================================

use("QuietSpace2026");

// ----------------------------------------------------------------------------
// Consulta 01: Identificación de mediciones acústicas que superan el umbral vigente
// ----------------------------------------------------------------------------
db.Medicion.aggregate([
  { $lookup: { from: "Umbral", localField: "Umb_ID", foreignField: "Umb_ID", as: "umbral" } },
  { $unwind: "$umbral" },
  { $match: { "umbral.Umb_Vigente": true, $expr: { $gt: ["$Med_NivelDB", "$umbral.Umb_NivelMaximoDB"] } } },
  {
    $project: {
      _id: 0,
      Medicion_ID: "$Med_ID",
      Nivel_Registrado_DB: "$Med_NivelDB",
      Umbral_Maximo_DB: "$umbral.Umb_NivelMaximoDB",
      Exceso_DB: { $subtract: ["$Med_NivelDB", "$umbral.Umb_NivelMaximoDB"] },
      FechaHora: "$Med_FechaHora"
    }
  }
]);

// ----------------------------------------------------------------------------
// Consulta 02: Trazabilidad geográfica de mediciones por sensor, espacio y sede
// ----------------------------------------------------------------------------
db.Medicion.aggregate([
  { $lookup: { from: "Sensor", localField: "Sen_ID", foreignField: "Sen_ID", as: "sensor" } },
  { $unwind: "$sensor" },
  { $lookup: { from: "Espacio", localField: "sensor.Esp_ID", foreignField: "Esp_ID", as: "espacio" } },
  { $unwind: "$espacio" },
  { $lookup: { from: "Sede", localField: "espacio.Sed_ID", foreignField: "Sed_ID", as: "sede" } },
  { $unwind: "$sede" },
  {
    $project: {
      _id: 0,
      Medicion_ID: "$Med_ID",
      Nivel_DB: "$Med_NivelDB",
      Sensor_Serie: "$sensor.Sen_CodigoSerie",
      Espacio: "$espacio.Esp_Nombre",
      Sede: "$sede.Sed_Nombre",
      Distrito: "$sede.Sed_Distrito"
    }
  }
]);

// ----------------------------------------------------------------------------
// Consulta 03: Monitoreo de alertas pendientes con clasificación y nivel de ruido asociado
// ----------------------------------------------------------------------------
db.Alerta.aggregate([
  { $match: { Ale_Estado: "PENDIENTE" } },
  { $lookup: { from: "TipoAlerta", localField: "TipA_ID", foreignField: "TipA_ID", as: "tipo" } },
  { $unwind: "$tipo" },
  { $lookup: { from: "Medicion", localField: "Med_ID", foreignField: "Med_ID", as: "medicion" } },
  { $unwind: "$medicion" },
  {
    $project: {
      _id: 0,
      Alerta_ID: "$Ale_ID",
      Estado: "$Ale_Estado",
      Tipo_Alerta: "$tipo.TipA_Nombre",
      Porcentaje_Umbral: "$tipo.TipA_PorcentajeUmbral",
      Nivel_Detectado_DB: "$medicion.Med_NivelDB",
      Fecha_Generacion: "$Ale_FechaHoraGeneracion"
    }
  }
]);

// ----------------------------------------------------------------------------
// Consulta 04: Auditoría de envío de notificaciones por alerta y canal
// ----------------------------------------------------------------------------
db.Notificacion.aggregate([
  { $lookup: { from: "Alerta", localField: "Ale_ID", foreignField: "Ale_ID", as: "alerta" } },
  { $unwind: "$alerta" },
  { $lookup: { from: "CanalNotificacion", localField: "Can_ID", foreignField: "Can_ID", as: "canal" } },
  { $unwind: "$canal" },
  {
    $project: {
      _id: 0,
      Notificacion_ID: "$Not_ID",
      Enviada: "$Not_Enviada",
      Fecha_Envio: "$Not_FechaEnvio",
      Alerta_ID: "$alerta.Ale_ID",
      Estado_Alerta: "$alerta.Ale_Estado",
      Canal: "$canal.Can_Nombre"
    }
  }
]);

// ----------------------------------------------------------------------------
// Consulta 05: Estadísticas descriptivas de ruido (promedio, máximo y mínimo) por sensor
// ----------------------------------------------------------------------------
db.Medicion.aggregate([
  {
    $group: {
      _id: "$Sen_ID",
      Total_Lecturas: { $sum: 1 },
      Promedio_DB: { $avg: "$Med_NivelDB" },
      Maximo_DB: { $max: "$Med_NivelDB" },
      Minimo_DB: { $min: "$Med_NivelDB" }
    }
  },
  {
    $project: {
      _id: 0,
      Sensor_ID: "$_id",
      Total_Lecturas: 1,
      Promedio_DB: { $round: ["$Promedio_DB", 2] },
      Maximo_DB: 1,
      Minimo_DB: 1
    }
  },
  { $sort: { Promedio_DB: -1 } }
]);

// ----------------------------------------------------------------------------
// Consulta 06: Inventario de sensores activos con especificaciones técnicas de su modelo
// ----------------------------------------------------------------------------
db.Sensor.aggregate([
  { $match: { Sen_Estado: "ACTIVO" } },
  { $lookup: { from: "ModeloSensor", localField: "Mod_ID", foreignField: "Mod_ID", as: "modelo" } },
  { $unwind: "$modelo" },
  {
    $project: {
      _id: 0,
      Sensor_ID: "$Sen_ID",
      Serie: "$Sen_CodigoSerie",
      Modelo: "$modelo.Mod_Nombre",
      Fabricante: "$modelo.Mod_Fabricante",
      Rango_Min_DB: "$modelo.Mod_RangoMinDB",
      Rango_Max_DB: "$modelo.Mod_RangoMaxDB",
      Precision_DB: "$modelo.Mod_PrecisionDB",
      Muestreo_Seg: "$modelo.Mod_FrecuenciaMuestreoSeg"
    }
  }
]);

// ----------------------------------------------------------------------------
// Consulta 07: Historial de mantenimientos realizados por sensor y espacio asignado
// ----------------------------------------------------------------------------
db.Mantenimiento.aggregate([
  { $lookup: { from: "Sensor", localField: "Sen_ID", foreignField: "Sen_ID", as: "sensor" } },
  { $unwind: "$sensor" },
  { $lookup: { from: "Espacio", localField: "sensor.Esp_ID", foreignField: "Esp_ID", as: "espacio" } },
  { $unwind: "$espacio" },
  {
    $project: {
      _id: 0,
      Mantenimiento_ID: "$Man_ID",
      Tipo: "$Man_Tipo",
      Estado: "$Man_Estado",
      Fecha_Realizada: "$Man_FechaRealizada",
      Sensor_Serie: "$sensor.Sen_CodigoSerie",
      Espacio: "$espacio.Esp_Nombre",
      Observacion: "$Man_Observacion"
    }
  }
]);

// ----------------------------------------------------------------------------
// Consulta 08: Dispositivos indicadores visuales (LED/pantallas) instalados en espacios activos
// ----------------------------------------------------------------------------
db.DispositivoIndicador.aggregate([
  { $match: { Dis_Estado: "ACTIVO" } },
  { $lookup: { from: "Espacio", localField: "Esp_ID", foreignField: "Esp_ID", as: "espacio" } },
  { $unwind: "$espacio" },
  {
    $project: {
      _id: 0,
      Dispositivo_ID: "$Dis_ID",
      Tipo_Indicador: "$Dis_Tipo",
      Codigo_Serie: "$Dis_CodigoSerie",
      Fecha_Instalacion: "$Dis_FechaInstalacin",
      Espacio: "$espacio.Esp_Nombre",
      Capacidad_Espacio: "$espacio.Esp_Capacidad"
    }
  }
]);

// ----------------------------------------------------------------------------
// Consulta 09: Evaluación de predicciones de ruido generadas por IA con alta confianza (>= 0.80)
// ----------------------------------------------------------------------------
db.Prediccion.find(
  { Pre_Confianza: { $gte: 0.80 } },
  {
    _id: 0,
    Prediccion_ID: "$Pre_ID",
    Fecha_Objetivo: "$Pre_FechaObjetivo",
    Nivel_Estimado_DB: "$Pre_NivelEstimadoDB",
    Confianza: "$Pre_Confianza",
    Version_Modelo: "$Pre_ModeloVersion"
  }
).sort({ Pre_Confianza: -1 });

// ----------------------------------------------------------------------------
// Consulta 10: Configuración de umbrales vigentes por franja horaria y predicción asociada
// ----------------------------------------------------------------------------
db.Umbral.aggregate([
  { $match: { Umb_Vigente: true } },
  { $lookup: { from: "FranjaHoraria", localField: "Fra_ID", foreignField: "Fra_ID", as: "franja" } },
  { $unwind: "$franja" },
  { $lookup: { from: "Prediccion", localField: "Pre_ID", foreignField: "Pre_ID", as: "prediccion" } },
  { $unwind: "$prediccion" },
  {
    $project: {
      _id: 0,
      Umbral_ID: "$Umb_ID",
      Franja: "$franja.Fra_Nombre",
      Horario: { $concat: ["$franja.Fra_HoraInicio", " - ", "$franja.Fra_HoraFin"] },
      Umbral_Maximo_DB: "$Umb_NivelMaximoDB",
      Estimado_IA_DB: "$prediccion.Pre_NivelEstimadoDB",
      Origen: "$Umb_Origen"
    }
  }
]);

// ----------------------------------------------------------------------------
// Consulta 11: Catálogo de espacios de estudio con su tipo de ambiente y umbral referencial
// ----------------------------------------------------------------------------
db.Espacio.aggregate([
  { $lookup: { from: "TipoEspacio", localField: "Tip_ID", foreignField: "Tip_ID", as: "tipo_espacio" } },
  { $unwind: "$tipo_espacio" },
  { $lookup: { from: "Sede", localField: "Sed_ID", foreignField: "Sed_ID", as: "sede" } },
  { $unwind: "$sede" },
  {
    $project: {
      _id: 0,
      Espacio_ID: "$Esp_ID",
      Nombre_Espacio: "$Esp_Nombre",
      Capacidad: "$Esp_Capacidad",
      Tipo_Zona: "$tipo_espacio.Tip_Nombre",
      Umbral_Referencial_DB: "$tipo_espacio.Tip_UmbralReferencialDB",
      Sede: "$sede.Sed_Nombre"
    }
  }
]);

// ----------------------------------------------------------------------------
// Consulta 12: Búsqueda de espacios silenciosos activos con capacidad mayor o igual a 20 personas
// ----------------------------------------------------------------------------
db.Espacio.find(
  { Esp_Estado: "ACTIVO", Esp_Capacidad: { $gte: 20 } },
  { _id: 0, Esp_ID: 1, Esp_Nombre: 1, Esp_Capacidad: 1, Esp_Estado: 1, Sed_ID: 1 }
).sort({ Esp_Capacidad: -1 });

// ----------------------------------------------------------------------------
// Consulta 13: Control de asignaciones vigentes de espacios por usuario institucional
// ----------------------------------------------------------------------------
db.Asignacion_Espacio.aggregate([
  { $match: { AsE_Estado: "VIGENTE" } },
  { $lookup: { from: "Usuario", localField: "Usu_ID", foreignField: "Usu_ID", as: "usuario" } },
  { $unwind: "$usuario" },
  { $lookup: { from: "Espacio", localField: "Esp_ID", foreignField: "Esp_ID", as: "espacio" } },
  { $unwind: "$espacio" },
  {
    $project: {
      _id: 0,
      Asignacion_ID: "$AsE_ID",
      Codigo_Alumno: "$usuario.Usu_CodigoInsti",
      Usuario: { $concat: ["$usuario.Usu_Nombre", " ", "$usuario.Usu_Apellido"] },
      Espacio: "$espacio.Esp_Nombre",
      Inicio: "$AsE_FechaInicio",
      Fin: "$AsE_FechaFin"
    }
  }
]);

// ----------------------------------------------------------------------------
// Consulta 14: Sesiones de clase programadas vinculadas a espacios asignados
// ----------------------------------------------------------------------------
db.SesionClase.aggregate([
  { $lookup: { from: "Asignacion_Espacio", localField: "AsE_ID", foreignField: "AsE_ID", as: "asignacion" } },
  { $unwind: "$asignacion" },
  { $lookup: { from: "Espacio", localField: "asignacion.Esp_ID", foreignField: "Esp_ID", as: "espacio" } },
  { $unwind: "$espacio" },
  {
    $project: {
      _id: 0,
      Sesion_ID: "$Ses_ID",
      Curso_Actividad: "$Ses_Nombre",
      Estado: "$Ses_Estado",
      Espacio: "$espacio.Esp_Nombre",
      Hora_Inicio: "$Ses_FechaHoraInicio",
      Hora_Fin: "$Ses_FechaHoraFin"
    }
  }
]);

// ----------------------------------------------------------------------------
// Consulta 15: Consolidado de reportes periódicos con métricas de ruido y total de alertas
// ----------------------------------------------------------------------------
db.Reporte.aggregate([
  { $lookup: { from: "Asignacion_Espacio", localField: "AsE_ID", foreignField: "AsE_ID", as: "asignacion" } },
  { $unwind: "$asignacion" },
  { $lookup: { from: "Espacio", localField: "asignacion.Esp_ID", foreignField: "Esp_ID", as: "espacio" } },
  { $unwind: "$espacio" },
  {
    $project: {
      _id: 0,
      Reporte_ID: "$Rep_ID",
      Periodo: "$Rep_TipoPeriodo",
      Espacio: "$espacio.Esp_Nombre",
      Promedio_DB: "$Rep_NivelPromedioDB",
      Maximo_DB: "$Rep_NivelMaximoDB",
      Total_Alertas: "$Rep_TotalAlertas",
      Fecha_Generacion: "$Rep_FechaGeneracion"
    }
  }
]);

// ----------------------------------------------------------------------------
// Consulta 16: Directorio de usuarios activos segmentados por rol en la plataforma
// ----------------------------------------------------------------------------
db.Usuario.aggregate([
  { $match: { Usu_Estado: "ACTIVO" } },
  { $lookup: { from: "Rol", localField: "Rol_ID", foreignField: "Rol_ID", as: "rol" } },
  { $unwind: "$rol" },
  {
    $project: {
      _id: 0,
      Usuario_ID: "$Usu_ID",
      Codigo: "$Usu_CodigoInsti",
      Nombre_Completo: { $concat: ["$Usu_Nombre", " ", "$Usu_Apellido"] },
      Correo: "$Usu_Correo",
      Rol: "$rol.Rol_Nombre",
      Descripcion_Rol: "$rol.Rol_Descripcion"
    }
  }
]);
