// =====================================================
// QuietSpace2026 - Validaciones de esquema (MongoDB)
// Uso: mongosh "<TU_CONNECTION_STRING>/<TU_BASE>" validaciones.js
// Crea cada colección con su $jsonSchema, o actualiza el validador si ya existe.
// =====================================================

function aplicarValidador(nombre, schema) {
  const existe = db.getCollectionNames().includes(nombre);
  if (existe) {
    db.runCommand({ collMod: nombre, validator: { $jsonSchema: schema } });
    print("Validador actualizado: " + nombre);
  } else {
    db.createCollection(nombre, { validator: { $jsonSchema: schema } });
    print("Colección creada: " + nombre);
  }
}

// ---------- Alerta ----------
aplicarValidador("Alerta", {
  bsonType: "object",
  required: ["_id", "Ale_Estado", "Ale_FechaAtencion", "Ale_FechaHoraGeneracion", "Ale_ID", "Med_ID", "TipA_ID"],
  properties: {
    _id: { bsonType: "objectId" },
    Ale_Estado: { bsonType: "string" },
    Ale_FechaAtencion: { bsonType: "date" },
    Ale_FechaHoraGeneracion: { bsonType: "date" },
    Ale_ID: { bsonType: "string" },
    Med_ID: { bsonType: "string" },
    TipA_ID: { bsonType: "string" }
  }
});

// ---------- Medicion ----------
aplicarValidador("Medicion", {
  bsonType: "object",
  required: ["_id", "Med_FechaHora", "Med_ID", "Med_NivelDB", "Sen_ID", "Umb_ID"],
  properties: {
    _id: { bsonType: "objectId" },
    Med_FechaHora: { bsonType: "date" },
    Med_ID: { bsonType: "string" },
    Med_NivelDB: { bsonType: "int" },
    Sen_ID: { bsonType: "string" },
    Umb_ID: { bsonType: "string" }
  }
});

// ---------- Usuario ----------
aplicarValidador("Usuario", {
  bsonType: "object",
  required: ["_id", "Rol_ID", "Usu_Apellido", "Usu_CodigoInsti", "Usu_Contrasena", "Usu_Correo", "Usu_Estado", "Usu_FechaRegistro", "Usu_ID", "Usu_Nombre"],
  properties: {
    _id: { bsonType: "objectId" },
    Rol_ID: { bsonType: "string" },
    Usu_Apellido: { bsonType: "string" },
    Usu_CodigoInsti: { bsonType: "string" },
    Usu_Contrasena: { bsonType: "string" },
    Usu_Correo: { bsonType: "string" },
    Usu_Estado: { bsonType: "string" },
    Usu_FechaRegistro: { bsonType: "date" },
    Usu_ID: { bsonType: "string" },
    Usu_Nombre: { bsonType: "string" }
  }
});

// ---------- Sensor ----------
aplicarValidador("Sensor", {
  bsonType: "object",
  required: ["_id", "Esp_ID", "Mod_ID", "Sen_CodigoSerie", "Sen_Estado", "Sen_FechaInstalacion", "Sen_ID"],
  properties: {
    _id: { bsonType: "objectId" },
    Esp_ID: { bsonType: "string" },
    Mod_ID: { bsonType: "string" },
    Sen_CodigoSerie: { bsonType: "string" },
    Sen_Estado: { bsonType: "string" },
    Sen_FechaInstalacion: { bsonType: "date" },
    Sen_ID: { bsonType: "string" }
  }
});

// ---------- Espacio ----------
aplicarValidador("Espacio", {
  bsonType: "object",
  required: ["_id", "Esp_Capacidad", "Esp_Estado", "Esp_ID", "Esp_Nombre", "Sed_ID", "Tip_ID"],
  properties: {
    _id: { bsonType: "objectId" },
    Esp_Capacidad: { bsonType: "int" },
    Esp_Estado: { bsonType: "string" },
    Esp_ID: { bsonType: "string" },
    Esp_Nombre: { bsonType: "string" },
    Sed_ID: { bsonType: "string" },
    Tip_ID: { bsonType: "string" }
  }
});

// ---------- Umbral ----------
aplicarValidador("Umbral", {
  bsonType: "object",
  required: ["_id", "Fra_ID", "Pre_ID", "Umb_FechaCalculo", "Umb_ID", "Umb_NivelMaximoDB", "Umb_Origen", "Umb_Vigente"],
  properties: {
    _id: { bsonType: "objectId" },
    Fra_ID: { bsonType: "string" },
    Pre_ID: { bsonType: "string" },
    Umb_FechaCalculo: { bsonType: "date" },
    Umb_ID: { bsonType: "string" },
    Umb_NivelMaximoDB: { bsonType: "int" },
    Umb_Origen: { bsonType: "string" },
    Umb_Vigente: { bsonType: "bool" }
  }
});

// ---------- Prediccion ----------
aplicarValidador("Prediccion", {
  bsonType: "object",
  required: ["_id", "Pre_Confianza", "Pre_FechaGeneracion", "Pre_FechaObjetivo", "Pre_ID", "Pre_ModeloVersion", "Pre_NivelEstimadoDB"],
  properties: {
    _id: { bsonType: "objectId" },
    Pre_Confianza: { bsonType: "double" },
    Pre_FechaGeneracion: { bsonType: "date" },
    Pre_FechaObjetivo: { bsonType: "date" },
    Pre_ID: { bsonType: "string" },
    Pre_ModeloVersion: { bsonType: "string" },
    Pre_NivelEstimadoDB: { bsonType: "int" }
  }
});

// ---------- Reporte ----------
aplicarValidador("Reporte", {
  bsonType: "object",
  required: ["_id", "AsE_ID", "Rep_FechaFin", "Rep_FechaGeneracion", "Rep_FechaInicio", "Rep_ID", "Rep_NivelMaximoDB", "Rep_NivelPromedioDB", "Rep_TipoPeriodo", "Rep_TotalAlertas"],
  properties: {
    _id: { bsonType: "objectId" },
    AsE_ID: { bsonType: "string" },
    Rep_FechaFin: { bsonType: "date" },
    Rep_FechaGeneracion: { bsonType: "date" },
    Rep_FechaInicio: { bsonType: "date" },
    Rep_ID: { bsonType: "string" },
    Rep_NivelMaximoDB: { bsonType: "int" },
    Rep_NivelPromedioDB: { bsonType: "double" },
    Rep_TipoPeriodo: { bsonType: "string" },
    Rep_TotalAlertas: { bsonType: "int" }
  }
});

print("Listo: validaciones aplicadas.");
