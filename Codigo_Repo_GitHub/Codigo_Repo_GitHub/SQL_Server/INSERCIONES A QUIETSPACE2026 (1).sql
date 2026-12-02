USE QuietSpace2026
GO

-- ============================================================================
-- 1. TABLAS INDEPENDIENTES (CATÁLOGOS BASE) - 10 registros c/u
-- ============================================================================

INSERT INTO Sede (Sed_Nombre, Sed_Direccion, Sed_Distrito, Sed_Estado) VALUES
('UPC Monterrico', 'Prolongación Primavera 2390', 'Santiago de Surco', 'ACTIVA'),
('UPC San Isidro', 'Av. Salaverry 2255', 'San Isidro', 'ACTIVA'),
('UPC San Miguel', 'Av. La Marina 2810', 'San Miguel', 'ACTIVA'),
('UPC Villa', 'Av. Alameda San Marcos Cdra. 2', 'Chorrillos', 'ACTIVA'),
('UNMSM Ciudad Universitaria', 'Av. Venezuela Cdra. 34', 'Lima', 'ACTIVA'),
('PUCP Campus Principal', 'Av. Universitaria 1801', 'San Miguel', 'ACTIVA'),
('Instituto Juan Velasco Alvarado', 'Av. Los Próceres 450', 'Santiago de Surco', 'ACTIVA'),
('Colegio Inca Yiracocha', 'Jr. Huánuco 712', 'Huánuco', 'ACTIVA'),
('Academia Preuniversitaria Sigma', 'Av. Arequipa 1420', 'Lince', 'ACTIVA'),
('Sede Norte Experimental', 'Av. Alfredo Mendiola 3540', 'Los Olivos', 'INACTIVA');
GO

INSERT INTO Rol (Rol_Nombre, Rol_Descripcion) VALUES
('ESTUDIANTE', 'Consulta niveles de ruido en tiempo real y predicciones de espacios'),
('DOCENTE', 'Visualiza alertas en aula y recibe reportes de dinámica acústica'),
('ENCARGADO', 'Gestiona espacios, configura umbrales y atiende alertas'),
('ADMINISTRADOR', 'Administra sedes, usuarios, sensores y configuración global'),
('TECNICO_IOT', 'Ejecuta instalaciones, calibraciones y mantenimientos de sensores'),
('ANALISTA_IA', 'Supervisa modelos predictivos y ajusta parámetros de confianza'),
('COORDINADOR_ACAD', 'Revisa reportes periódicos para planificación de aulas'),
('SEGURIDAD_CAMPUS', 'Recibe alertas críticas para intervención presencial en zonas comunes'),
('INVITADO', 'Acceso de solo lectura a indicadores públicos de biblioteca'),
('AUDITOR', 'Revisa historial de alertas, mantenimientos y cumplimiento normativo');
GO

INSERT INTO TipoEspacio (Tip_Nombre, Tip_Descripcion, Tip_UmbralReferencialDB, Tip_Estado) VALUES
('BIBLIOTECA', 'Sala de lectura y estudio silencioso individual', 40, 'ACTIVO'),
('AULA', 'Salón estándar para clases teóricas', 55, 'ACTIVO'),
('SALA_GRUPAL', 'Cubículo cerrado para trabajos colaborativos', 60, 'ACTIVO'),
('LABORATORIO', 'Ambiente con equipos de cómputo o hardware', 58, 'ACTIVO'),
('AUDITORIO', 'Recinto amplio para conferencias y ponencias', 65, 'ACTIVO'),
('HEMEROTECA', 'Zona de consulta documental de silencio estricto', 35, 'ACTIVO'),
('SALA_DOCENTES', 'Área de preparación y descanso para profesores', 50, 'ACTIVO'),
('ZONA_COMUN', 'Pasillos y áreas abiertas de estudio libre', 68, 'ACTIVO'),
('SALA_SUSTENTACION', 'Ambiente reservado para exposiciones y tesis', 48, 'ACTIVO'),
('TALLER_ARQUITECTURA', 'Espacio amplio para maquetas y trabajo práctico', 62, 'INACTIVO');
GO

INSERT INTO ModeloSensor (Mod_Nombre, Mod_Fabricante, Mod_RangoMinDB, Mod_RangoMaxDB, Mod_PrecisionDB, Mod_FrecuenciaMuestreoSeg, Mod_Estado) VALUES
('SND-200', 'AcmeSensors', 30, 130, 1.5, 10, 'ACTIVO'),
('QSM-Pro1', 'ZeroOne IoT', 25, 120, 1.0, 5, 'ACTIVO'),
('AcoustiSense-X', 'SoundTech', 30, 125, 1.2, 10, 'ACTIVO'),
('DecibelGuard-V2', 'IoTPeru', 35, 135, 2.0, 15, 'ACTIVO'),
('SilentNode-Mini', 'ZeroOne IoT', 20, 110, 0.8, 5, 'ACTIVO'),
('EchoMeter-300', 'Bosch IoT', 30, 140, 1.0, 10, 'ACTIVO'),
('CampusMic-Lite', 'AcmeSensors', 35, 120, 2.5, 30, 'ACTIVO'),
('WaveTrack-HD', 'AudioMetrics', 25, 130, 1.1, 5, 'ACTIVO'),
('NoiseWatch-100', 'SoundTech', 30, 115, 1.8, 20, 'ACTIVO'),
('LegacySound-01', 'OldTech', 40, 110, 3.0, 60, 'DESCONTINUADO');
GO

INSERT INTO FranjaHoraria (Fra_Nombre, Fra_HoraInicio, Fra_HoraFin) VALUES
('MADRUGADA', '06:00:00', '07:59:59'),
('MAÑANA_TEMPRANO', '08:00:00', '09:59:59'),
('MAÑANA_PICO', '10:00:00', '12:59:59'),
('MEDIODIA', '13:00:00', '14:59:59'),
('TARDE_TEMPRANO', '15:00:00', '16:59:59'),
('TARDE_PICO', '17:00:00', '18:59:59'),
('NOCHE_INICIO', '19:00:00', '20:59:59'),
('NOCHE_CIERRE', '21:00:00', '22:59:59'),
('CAMBIO_TURNO_AM', '12:45:00', '13:15:00'),
('CAMBIO_TURNO_PM', '18:45:00', '19:15:00');
GO

INSERT INTO TipoAlerta (TipA_Nombre, TipA_Descripcion, TipA_PorcentajeUmbral, TipoA_Estado) VALUES
('INFORMATIVA', 'Ruido en 75% del umbral; monitoreo preventivo', 75, 'ACTIVO'),
('PREVENTIVA_BAJA', 'Ruido alcanza el 80% del umbral; aviso al docente', 80, 'ACTIVO'),
('PREVENTIVA_MEDIA', 'Ruido alcanza el 85% del umbral permitido', 85, 'ACTIVO'),
('PREVENTIVA_ALTA', 'Ruido alcanza el 90% del umbral; riesgo de interrupción', 90, 'ACTIVO'),
('ADVERTENCIA_INMINENTE', 'Ruido al 95% del límite máximo', 95, 'ACTIVO'),
('CRITICA_NIVEL_1', 'Ruido supera el 100% del umbral configurado', 100, 'ACTIVO'),
('CRITICA_NIVEL_2', 'Ruido supera en 110% el umbral; intervención requerida', 110, 'ACTIVO'),
('CRITICA_EXTREMA', 'Ruido supera el 125% del umbral; contaminación severa', 125, 'ACTIVO'),
('PICO_SUBITO', 'Incremento abrupto superior al 130% del umbral', 130, 'ACTIVO'),
('TEST_SISTEMA', 'Alerta de prueba para calibración de dispositivos', 50, 'INACTIVO');
GO

INSERT INTO CanalNotificacion (Can_Nombre, Can_Descripcion, Can_Estado) VALUES
('APP_MOVIL', 'Notificación push silenciosa en aplicación móvil', 'ACTIVO'),
('PANEL_WEB', 'Alerta discreta en el dashboard web de gestión', 'ACTIVO'),
('CORREO', 'Envío de reporte y alerta por correo institucional', 'ACTIVO'),
('PANTALLA_AULA', 'Aviso visual en pantalla principal del salón', 'ACTIVO'),
('LUZ_INDICADORA', 'Cambio de color en baliza LED del espacio', 'ACTIVO'),
('TELEGRAM_BOT', 'Mensaje instantáneo vía bot institucional', 'ACTIVO'),
('SMS_URGENTE', 'Mensaje de texto para alertas críticas sin datos', 'ACTIVO'),
('WEBHOOK_TEAMS', 'Notificación en canal de Microsoft Teams', 'ACTIVO'),
('TOTEM_PASILLO', 'Indicador en pantalla informativa de biblioteca', 'ACTIVO'),
('FAX_LEGACY', 'Canal antiguo fuera de servicio', 'INACTIVO');
GO

-- ============================================================================
-- 2. TABLAS CON DEPENDENCIAS DE PRIMER NIVEL - 10 registros c/u
-- ============================================================================

INSERT INTO Usuario (Usu_CodigoInsti, Usu_Nombre, Usu_Apellido, Usu_Correo, Usu_Contrasena, Usu_FechaRegistro, Usu_Estado, Rol_ID) VALUES
('U20241I779', 'Jordan Jesús', 'Toledo Quispicondor', 'u20241i779@upc.edu.pe', 'hash_pwd_01', '2026-03-01 08:00:00', 'ACTIVO', 1),
('U20251B279', 'Paolo Cesar', 'Bravo Canchanya', 'u20251b279@upc.edu.pe', 'hash_pwd_02', '2026-03-01 08:05:00', 'ACTIVO', 1),
('U202511512', 'Juaquin Alonzo', 'Aldazabal Fonseca', 'u202511512@upc.edu.pe', 'hash_pwd_03', '2026-03-01 08:10:00', 'ACTIVO', 1),
('D202010542', 'Allison', 'Urriburú', 'aurriburu@upc.edu.pe', 'hash_pwd_04', '2026-03-01 08:15:00', 'ACTIVO', 2),
('D201810321', 'Laura', 'Quispicondor Rodriguez', 'lquispicondor@upc.edu.pe', 'hash_pwd_05', '2026-03-01 08:20:00', 'ACTIVO', 2),
('E202210891', 'Joel', 'Santana Lopez', 'jsantana@upc.edu.pe', 'hash_pwd_06', '2026-03-01 08:30:00', 'ACTIVO', 3),
('E202310412', 'Alanis', 'Enciso Rodriguez', 'aenciso@upc.edu.pe', 'hash_pwd_07', '2026-03-01 08:35:00', 'ACTIVO', 3),
('A20251G936', 'Eduardo Enrique', 'Lino Cruz', 'u20251g936@upc.edu.pe', 'hash_pwd_08', '2026-03-01 09:00:00', 'ACTIVO', 4),
('T20251K559', 'Luis Daniel', 'Riojas Bernal', 'u20251k559@upc.edu.pe', 'hash_pwd_09', '2026-03-01 09:10:00', 'ACTIVO', 5),
('U20241I824', 'Alvaro José', 'Cari Quispe', 'u20241i824@upc.edu.pe', 'hash_pwd_10', '2026-03-01 09:20:00', 'INACTIVO', 7);
GO

INSERT INTO Espacio (Esp_Nombre, Esp_Capacidad, Esp_Estado, Sed_ID, Tip_ID) VALUES
('Sala de estudio 1', 30, 'ACTIVO', 1, 1),
('Aula B-204', 40, 'ACTIVO', 1, 2),
('Cubículo Grupal A-102', 8, 'ACTIVO', 2, 3),
('Laboratorio C-301', 25, 'ACTIVO', 2, 4),
('Biblioteca Piso 2', 60, 'ACTIVO', 3, 1),
('Aula Magna D-101', 120, 'ACTIVO', 4, 5),
('Hemeroteca Central', 20, 'ACTIVO', 5, 6),
('Sala Lectura Principal', 45, 'ACTIVO', 7, 1),
('Biblioteca Escolar 01', 35, 'ACTIVO', 8, 1),
('Aula Física 03', 30, 'ACTIVO', 9, 2);
GO

INSERT INTO Prediccion (Pre_FechaObjetivo, Pre_NivelEstimadoDB, Pre_Confianza, Pre_ModeloVersion, Pre_FechaGeneracion) VALUES
('2026-03-16 10:00:00', 48, 0.87, 'v1.0', '2026-03-15 06:00:00'),
('2026-03-16 15:00:00', 62, 0.91, 'v1.0', '2026-03-15 06:00:00'),
('2026-03-16 11:30:00', 66, 0.84, 'v1.0', '2026-03-15 06:00:00'),
('2026-03-16 17:00:00', 60, 0.89, 'v1.1', '2026-03-15 06:05:00'),
('2026-03-16 09:00:00', 38, 0.94, 'v1.1', '2026-03-15 06:05:00'),
('2026-03-16 19:30:00', 70, 0.82, 'v1.1', '2026-03-15 06:10:00'),
('2026-03-16 14:00:00', 34, 0.95, 'v1.2', '2026-03-15 06:10:00'),
('2026-03-16 12:00:00', 55, 0.86, 'v1.2', '2026-03-15 06:15:00'),
('2026-03-16 10:30:00', 58, 0.79, 'v1.2', '2026-03-15 06:15:00'),
('2026-03-16 16:00:00', 64, 0.88, 'v1.2', '2026-03-15 06:20:00');
GO

-- ============================================================================
-- 3. TABLAS CON DEPENDENCIAS DE SEGUNDO NIVEL - 10 registros c/u
-- ============================================================================

INSERT INTO Asignacion_Espacio (AsE_FechaInicio, AsE_FechaFin, AsE_Estado, Usu_ID, Esp_ID) VALUES
('2026-03-01 08:00:00', NULL, 'VIGENTE', 6, 1),
('2026-03-01 08:00:00', NULL, 'VIGENTE', 4, 2),
('2026-03-01 08:00:00', '2026-07-15 22:00:00', 'VIGENTE', 6, 3),
('2026-03-01 08:00:00', NULL, 'VIGENTE', 5, 4),
('2026-03-01 08:00:00', NULL, 'VIGENTE', 7, 5),
('2026-03-01 08:00:00', '2026-07-15 22:00:00', 'VIGENTE', 4, 6),
('2026-03-01 08:00:00', NULL, 'VIGENTE', 7, 7),
('2026-03-01 08:00:00', NULL, 'VIGENTE', 7, 8),
('2026-03-01 08:00:00', NULL, 'VIGENTE', 6, 9),
('2026-01-10 08:00:00', '2026-02-28 22:00:00', 'FINALIZADA', 5, 10);
GO

INSERT INTO Sensor (Sen_CodigoSerie, Sen_FechaInstalacion, Sen_Estado, Esp_ID, Mod_ID) VALUES
('SN-000123', '2026-03-02 09:00:00', 'ACTIVO', 1, 1),
('SN-000124', '2026-03-02 09:15:00', 'ACTIVO', 2, 2),
('SN-000125', '2026-03-02 09:30:00', 'ACTIVO', 3, 3),
('SN-000126', '2026-03-02 09:45:00', 'ACTIVO', 4, 4),
('SN-000127', '2026-03-02 10:00:00', 'ACTIVO', 5, 5),
('SN-000128', '2026-03-02 10:15:00', 'ACTIVO', 6, 6),
('SN-000129', '2026-03-02 10:30:00', 'ACTIVO', 7, 7),
('SN-000130', '2026-03-02 10:45:00', 'ACTIVO', 8, 8),
('SN-000131', '2026-03-02 11:00:00', 'MANTENIMIENTO', 9, 9),
('SN-000132', '2026-03-02 11:15:00', 'INACTIVO', 10, 10);
GO

INSERT INTO Umbral (Umb_NivelMaximoDB, Umb_Origen, Umb_FechaCalculo, Umb_Vigente, Fra_ID, Pre_ID) VALUES
(45, 'IA', '2026-03-15 06:05:00', 1, 3, 1),
(55, 'MANUAL', '2026-03-15 06:10:00', 1, 5, 2),
(60, 'IA', '2026-03-15 06:15:00', 1, 3, 3),
(58, 'MANUAL', '2026-03-15 06:20:00', 1, 6, 4),
(40, 'IA', '2026-03-15 06:25:00', 1, 2, 5),
(65, 'IA', '2026-03-15 06:30:00', 1, 7, 6),
(35, 'MANUAL', '2026-03-15 06:35:00', 1, 4, 7),
(45, 'IA', '2026-03-15 06:40:00', 1, 3, 8),
(45, 'MANUAL', '2026-03-15 06:45:00', 1, 3, 9),
(55, 'IA', '2026-03-10 06:00:00', 0, 5, 10);
GO

INSERT INTO DispositivoIndicador (Dis_Tipo, Dis_CodigoSerie, Dis_FechaInstalacin, Dis_Estado, Esp_ID) VALUES
('LED', 'DI-000045', '2026-03-02 11:00:00', 'ACTIVO', 1),
('PANTALLA', 'DI-000046', '2026-03-02 11:10:00', 'ACTIVO', 2),
('LED', 'DI-000047', '2026-03-02 11:20:00', 'ACTIVO', 3),
('PANTALLA', 'DI-000048', '2026-03-02 11:30:00', 'ACTIVO', 4),
('LED', 'DI-000049', '2026-03-02 11:40:00', 'ACTIVO', 5),
('PANTALLA', 'DI-000050', '2026-03-02 11:50:00', 'ACTIVO', 6),
('LED', 'DI-000051', '2026-03-02 12:00:00', 'ACTIVO', 7),
('LED', 'DI-000052', '2026-03-02 12:10:00', 'ACTIVO', 8),
('PANTALLA', 'DI-000053', '2026-03-02 12:20:00', 'INACTIVO', 9),
('LED', 'DI-000054', '2026-03-02 12:30:00', 'INACTIVO', 10);
GO

-- ============================================================================
-- 4. TABLAS OPERATIVAS Y TRANSACCIONALES - 10 registros c/u
-- ============================================================================

INSERT INTO Mantenimiento (Man_Tipo, Man_FechaProgramada, Man_FechaRealizada, Man_Estado, Man_Observacion, Sen_ID) VALUES
('INSTALACION', '2026-03-02 09:00:00', '2026-03-02 09:10:00', 'REALIZADO', 'Instalación inicial en Sala 1', 1),
('REVISION', '2026-03-10 14:00:00', '2026-03-10 14:20:00', 'REALIZADO', 'Calibración acústica verificada', 2),
('INSTALACION', '2026-03-02 09:30:00', '2026-03-02 09:40:00', 'REALIZADO', 'Montaje en techo de cubículo', 3),
('REVISION', '2026-03-12 10:00:00', '2026-03-12 10:15:00', 'REALIZADO', 'Sin novedades técnicas', 4),
('REPARACION', '2026-03-13 16:00:00', '2026-03-13 16:45:00', 'REALIZADO', 'Reemplazo de micrófono condensador', 5),
('INSTALACION', '2026-03-02 10:15:00', '2026-03-02 10:30:00', 'REALIZADO', 'Instalación en auditorio principal', 6),
('REVISION', '2026-03-20 09:00:00', NULL, 'PROGRAMADO', 'Revisión trimestral preventiva', 7),
('REVISION', '2026-03-22 11:00:00', NULL, 'PROGRAMADO', 'Verificación de conectividad Wi-Fi', 8),
('REPARACION', '2026-03-18 15:00:00', NULL, 'PROGRAMADO', 'Falla intermitente de transmisión', 9),
('REVISION', '2026-03-14 08:00:00', NULL, 'CANCELADO', 'Equipo dado de baja por renovación', 10);
GO

INSERT INTO Medicion (Med_NivelDB, Med_FechaHora, Sen_ID, Umb_ID) VALUES
(52, '2026-03-15 10:00:00', 1, 1), -- Supera umbral 45 (Med_ID = 1)
(73, '2026-03-15 15:10:00', 2, 2), -- Supera umbral 55 (Med_ID = 2)
(78, '2026-03-15 15:25:00', 2, 2), -- Supera umbral 55 (Med_ID = 3)
(68, '2026-03-15 11:30:00', 3, 3), -- Supera umbral 60 (Med_ID = 4)
(64, '2026-03-15 17:15:00', 4, 4), -- Supera umbral 58 (Med_ID = 5)
(36, '2026-03-15 08:45:00', 5, 5), -- Normal (< 40)
(74, '2026-03-15 19:40:00', 6, 6), -- Supera umbral 65 (Med_ID = 7)
(43, '2026-03-15 13:30:00', 7, 7), -- Supera umbral 35 (Med_ID = 8)
(56, '2026-03-15 12:05:00', 8, 8), -- Supera umbral 45 (Med_ID = 9)
(61, '2026-03-15 10:40:00', 9, 9); -- Supera umbral 45 (Med_ID = 10)
GO

INSERT INTO Alerta (Ale_FechaHoraGeneracion, Ale_Estado, Ale_FechaAtencion, Med_ID, TipA_ID) VALUES
('2026-03-15 10:00:05', 'PENDIENTE', NULL, 1, 6),
('2026-03-15 15:10:05', 'ATENDIDA', '2026-03-15 15:15:00', 2, 8),
('2026-03-15 15:25:05', 'PENDIENTE', NULL, 3, 8),
('2026-03-15 11:30:05', 'ATENDIDA', '2026-03-15 11:36:00', 4, 7),
('2026-03-15 17:15:05', 'PENDIENTE', NULL, 5, 7),
('2026-03-15 19:40:05', 'ATENDIDA', '2026-03-15 19:48:00', 7, 7),
('2026-03-15 13:30:05', 'PENDIENTE', NULL, 8, 7),
('2026-03-15 12:05:05', 'DESCARTADA', '2026-03-15 12:10:00', 9, 6),
('2026-03-15 10:40:05', 'PENDIENTE', NULL, 10, 8),
('2026-03-15 10:02:00', 'ATENDIDA', '2026-03-15 10:05:00', 1, 4);
GO

INSERT INTO Notificacion (Not_FechaEnvio, Not_Enviada, Ale_ID, Can_ID) VALUES
('2026-03-15 10:00:10', 1, 1, 3),
('2026-03-15 15:10:10', 1, 2, 4),
('2026-03-15 15:25:10', 1, 3, 1),
('2026-03-15 11:30:10', 1, 4, 2),
('2026-03-15 17:15:10', 1, 5, 1),
('2026-03-15 19:40:10', 1, 6, 5),
('2026-03-15 13:30:10', 0, 7, 2),
('2026-03-15 12:05:10', 1, 8, 3),
('2026-03-15 10:40:10', 0, 9, 1),
('2026-03-15 10:02:05', 1, 10, 5);
GO

INSERT INTO SesionClase (Ses_Nombre, Ses_FechaHoraInicio, Ses_FechaHoraFin, Ses_Estado, AsE_ID) VALUES
('Taller de Estudio Silencioso', '2026-03-15 09:00:00', '2026-03-15 11:00:00', 'FINALIZADA', 1),
('Física II', '2026-03-15 15:00:00', '2026-03-15 17:00:00', 'FINALIZADA', 2),
('Asesoría Tesis Grupales', '2026-03-15 11:00:00', '2026-03-15 13:00:00', 'FINALIZADA', 3),
('Base de Datos Avanzada', '2026-03-15 17:00:00', '2026-03-15 19:00:00', 'FINALIZADA', 4),
('Lectura de Investigación', '2026-03-16 08:00:00', '2026-03-16 10:00:00', 'PROGRAMADA', 5),
('Conferencia Ingeniería IoT', '2026-03-15 19:00:00', '2026-03-15 21:00:00', 'FINALIZADA', 6),
('Consulta de Archivos Históricos', '2026-03-16 13:00:00', '2026-03-16 15:00:00', 'PROGRAMADA', 7),
('Preparación Exámenes Parciales', '2026-03-16 11:00:00', '2026-03-16 13:00:00', 'PROGRAMADA', 8),
('Plan Lector Secundaria', '2026-03-16 10:00:00', '2026-03-16 12:00:00', 'PROGRAMADA', 9),
('Seminario Preuniversitario', '2026-02-20 09:00:00', '2026-02-20 11:00:00', 'FINALIZADA', 10);
GO

INSERT INTO Reporte (Rep_TipoPeriodo, Rep_FechaInicio, Rep_FechaFin, Rep_NivelPromedioDB, Rep_NivelMaximoDB, Rep_TotalAlertas, Rep_FechaGeneracion, AsE_ID) VALUES
('SEMANAL', '2026-03-09 00:00:00', '2026-03-15 23:59:59', 46.25, 58, 3, '2026-03-15 23:59:59', 1),
('SEMANAL', '2026-03-09 00:00:00', '2026-03-15 23:59:59', 75.50, 78, 4, '2026-03-15 23:59:59', 2),
('SEMANAL', '2026-03-09 00:00:00', '2026-03-15 23:59:59', 64.10, 68, 2, '2026-03-15 23:59:59', 3),
('SEMANAL', '2026-03-09 00:00:00', '2026-03-15 23:59:59', 61.80, 64, 2, '2026-03-15 23:59:59', 4),
('DIARIO', '2026-03-15 00:00:00', '2026-03-15 23:59:59', 36.00, 39, 0, '2026-03-15 23:59:59', 5),
('DIARIO', '2026-03-15 00:00:00', '2026-03-15 23:59:59', 71.20, 74, 1, '2026-03-15 23:59:59', 6),
('DIARIO', '2026-03-15 00:00:00', '2026-03-15 23:59:59', 41.50, 43, 1, '2026-03-15 23:59:59', 7),
('SEMANAL', '2026-03-09 00:00:00', '2026-03-15 23:59:59', 53.40, 56, 2, '2026-03-15 23:59:59', 8),
('SEMANAL', '2026-03-09 00:00:00', '2026-03-15 23:59:59', 59.90, 61, 3, '2026-03-15 23:59:59', 9),
('MENSUAL', '2026-02-01 00:00:00', '2026-02-28 23:59:59', 52.10, 63, 5, '2026-03-01 00:10:00', 10);
GO