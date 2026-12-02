USE QuietSpace2026
GO

-- 1
SELECT sd.Sed_Nombre AS Sede,
       e.Esp_Nombre AS Espacio,
       COUNT(m.Med_ID) AS TotalMediciones,
       AVG(m.Med_NivelDB * 1.0) AS PromedioDB
FROM Sede sd
JOIN Espacio e ON e.Sed_ID = sd.Sed_ID
JOIN Sensor s ON s.Esp_ID = e.Esp_ID
JOIN Medicion m ON m.Sen_ID = s.Sen_ID
WHERE e.Esp_Estado = 'ACTIVO'
GROUP BY sd.Sed_ID, sd.Sed_Nombre, e.Esp_ID, e.Esp_Nombre

-- 2
SELECT sd.Sed_Nombre AS Sede,
       (SELECT COUNT(*)
        FROM Espacio e
        JOIN Sensor s ON s.Esp_ID = e.Esp_ID
        WHERE e.Sed_ID = sd.Sed_ID) AS TotalSensores
FROM Sede sd

-- 3 DESTACA
-- DESTACA
SELECT e.Esp_Nombre AS Espacio,
       AVG(m.Med_NivelDB * 1.0) AS PromedioEspacioDB
FROM Espacio e
JOIN Sensor s ON s.Esp_ID = e.Esp_ID
JOIN Medicion m ON m.Sen_ID = s.Sen_ID
WHERE e.Esp_Estado = 'ACTIVO'
GROUP BY e.Esp_ID, e.Esp_Nombre
HAVING AVG(m.Med_NivelDB * 1.0) > (
    SELECT AVG(m2.Med_NivelDB * 1.0)
    FROM Medicion m2
)

-- 4 DESTACA
-- DESTACA
SELECT e.Esp_Nombre AS Espacio,
       COUNT(a.Ale_ID) AS TotalAlertas
FROM Espacio e
JOIN Sensor s ON s.Esp_ID = e.Esp_ID
JOIN Medicion m ON m.Sen_ID = s.Sen_ID
JOIN Alerta a ON a.Med_ID = m.Med_ID
GROUP BY e.Esp_ID, e.Esp_Nombre
HAVING COUNT(a.Ale_ID) = (
    SELECT MAX(t.Total)
    FROM (
        SELECT s2.Esp_ID, COUNT(a2.Ale_ID) AS Total
        FROM Sensor s2
        JOIN Medicion m2 ON m2.Sen_ID = s2.Sen_ID
        JOIN Alerta a2 ON a2.Med_ID = m2.Med_ID
        GROUP BY s2.Esp_ID
    ) AS t
)

-- 5
SELECT u.Usu_CodigoInsti AS Codigo,
       u.Usu_Nombre AS Nombre,
       u.Usu_Apellido AS Apellido
FROM Usuario u
WHERE EXISTS (
    SELECT 1
    FROM Asignacion_Espacio ae
    WHERE ae.Usu_ID = u.Usu_ID
      AND ae.AsE_Estado = 'VIGENTE'
)

-- 6 DESTACA
-- DESTACA
SELECT s.Sen_CodigoSerie AS CodigoSerie,
       s.Sen_Estado AS Estado
FROM Sensor s
WHERE NOT EXISTS (
    SELECT 1
    FROM Mantenimiento mn
    WHERE mn.Sen_ID = s.Sen_ID
      AND mn.Man_Estado = 'REALIZADO'
)

-- 7
SELECT r.Rol_Nombre AS Rol,
       (SELECT COUNT(*)
        FROM Usuario u
        WHERE u.Rol_ID = r.Rol_ID) AS CantidadUsuarios
FROM Rol r

-- 8
SELECT te.Tip_Nombre AS TipoEspacio,
       MAX(m.Med_NivelDB) AS MaximoDB,
       MIN(m.Med_NivelDB) AS MinimoDB,
       AVG(m.Med_NivelDB * 1.0) AS PromedioDB
FROM TipoEspacio te
JOIN Espacio e ON e.Tip_ID = te.Tip_ID
JOIN Sensor s ON s.Esp_ID = e.Esp_ID
JOIN Medicion m ON m.Sen_ID = s.Sen_ID
GROUP BY te.Tip_ID, te.Tip_Nombre

-- 9 DESTACA
-- DESTACA
SELECT a.Ale_ID AS IdAlerta,
       ta.TipA_Nombre AS TipoAlerta,
       m.Med_NivelDB AS NivelMedidoDB,
       u.Umb_NivelMaximoDB AS UmbralMaximoDB,
       (m.Med_NivelDB - u.Umb_NivelMaximoDB) AS ExcesoDB
FROM Alerta a
JOIN TipoAlerta ta ON ta.TipA_ID = a.TipA_ID
JOIN Medicion m ON m.Med_ID = a.Med_ID
JOIN Umbral u ON u.Umb_ID = m.Umb_ID
WHERE a.Ale_Estado = 'PENDIENTE'
  AND (m.Med_NivelDB - u.Umb_NivelMaximoDB) > 10

-- 10
SELECT ms.Mod_Fabricante AS Fabricante,
       COUNT(mn.Man_ID) AS TotalMantenimientos
FROM ModeloSensor ms
JOIN Sensor s ON s.Mod_ID = ms.Mod_ID
JOIN Mantenimiento mn ON mn.Sen_ID = s.Sen_ID
WHERE mn.Man_Estado = 'REALIZADO'
GROUP BY ms.Mod_Fabricante
HAVING COUNT(mn.Man_ID) > 1

-- 11
SELECT p.Pre_ID AS IdPrediccion,
       p.Pre_ModeloVersion AS VersionModelo,
       p.Pre_NivelEstimadoDB AS NivelEstimadoDB,
       p.Pre_Confianza AS Confianza
FROM Prediccion p
WHERE p.Pre_NivelEstimadoDB > (
    SELECT AVG(p2.Pre_NivelEstimadoDB * 1.0)
    FROM Prediccion p2
    WHERE p2.Pre_ModeloVersion = p.Pre_ModeloVersion
)

-- 12
SELECT cn.Can_Nombre AS Canal,
       cn.Can_Descripcion AS Descripcion
FROM CanalNotificacion cn
WHERE cn.Can_Estado = 'ACTIVO'
  AND NOT EXISTS (
      SELECT 1
      FROM Notificacion n
      WHERE n.Can_ID = cn.Can_ID
  )

-- 13
SELECT u.Usu_CodigoInsti AS CodigoUsuario,
       u.Usu_Nombre AS Nombre,
       u.Usu_Apellido AS Apellido,
       AVG(r.Rep_TotalAlertas * 1.0) AS PromedioAlertas,
       MAX(r.Rep_NivelMaximoDB) AS PicoMaximoDB
FROM Usuario u
JOIN Asignacion_Espacio ae ON ae.Usu_ID = u.Usu_ID
JOIN Reporte r ON r.AsE_ID = ae.AsE_ID
GROUP BY u.Usu_ID, u.Usu_CodigoInsti, u.Usu_Nombre, u.Usu_Apellido

-- 14
SELECT fh.Fra_Nombre AS FranjaHoraria,
       fh.Fra_HoraInicio AS HoraInicio,
       fh.Fra_HoraFin AS HoraFin,
       COUNT(m.Med_ID) AS TotalMediciones
FROM FranjaHoraria fh
JOIN Umbral u ON u.Fra_ID = fh.Fra_ID
JOIN Medicion m ON m.Umb_ID = u.Umb_ID
GROUP BY fh.Fra_ID, fh.Fra_Nombre, fh.Fra_HoraInicio, fh.Fra_HoraFin

-- 15
SELECT e.Esp_Nombre AS Espacio,
       e.Esp_Capacidad AS Capacidad
FROM Espacio e
WHERE EXISTS (
    SELECT 1
    FROM Sensor s
    WHERE s.Esp_ID = e.Esp_ID
      AND s.Sen_Estado = 'ACTIVO'
)
  AND EXISTS (
    SELECT 1
    FROM DispositivoIndicador di
    WHERE di.Esp_ID = e.Esp_ID
      AND di.Dis_Estado = 'ACTIVO'
)

-- 16
SELECT sd.Sed_Nombre AS Sede,
       e.Esp_Nombre AS Espacio,
       COUNT(sc.Ses_ID) AS SesionesFinalizadas
FROM Sede sd
JOIN Espacio e ON e.Sed_ID = sd.Sed_ID
JOIN Asignacion_Espacio ae ON ae.Esp_ID = e.Esp_ID
JOIN SesionClase sc ON sc.AsE_ID = ae.AsE_ID
WHERE sc.Ses_Estado = 'FINALIZADA'
GROUP BY sd.Sed_ID, sd.Sed_Nombre, e.Esp_ID, e.Esp_Nombre

-- 17
SELECT ta.TipA_Nombre AS TipoAlerta,
       COUNT(a.Ale_ID) AS TotalAlertas
FROM TipoAlerta ta
JOIN Alerta a ON a.TipA_ID = ta.TipA_ID
GROUP BY ta.TipA_ID, ta.TipA_Nombre
HAVING COUNT(a.Ale_ID) = (
    SELECT MAX(t.Total)
    FROM (
        SELECT TipA_ID, COUNT(Ale_ID) AS Total
        FROM Alerta
        GROUP BY TipA_ID
    ) AS t
)

-- 18
CREATE PROCEDURE dbo.sp_AlertasPorEstado
    @Estado VARCHAR(20)
AS
BEGIN
    SELECT a.Ale_ID AS IdAlerta,
           e.Esp_Nombre AS Espacio,
           ta.TipA_Nombre AS TipoAlerta,
           m.Med_NivelDB AS NivelDB,
           a.Ale_FechaHoraGeneracion AS FechaGeneracion
    FROM Alerta a
    JOIN TipoAlerta ta ON ta.TipA_ID = a.TipA_ID
    JOIN Medicion m ON m.Med_ID = a.Med_ID
    JOIN Sensor s ON s.Sen_ID = m.Sen_ID
    JOIN Espacio e ON e.Esp_ID = s.Esp_ID
    WHERE a.Ale_Estado = @Estado
END
GO

EXEC dbo.sp_AlertasPorEstado 'PENDIENTE'

-- 19
CREATE PROCEDURE dbo.sp_MedicionesPorAnio
    @Anio INT
AS
BEGIN
    SELECT MONTH(m.Med_FechaHora) AS Mes,
           COUNT(m.Med_ID) AS TotalMediciones,
           AVG(m.Med_NivelDB * 1.0) AS PromedioDB
    FROM Medicion m
    WHERE YEAR(m.Med_FechaHora) = @Anio
    GROUP BY MONTH(m.Med_FechaHora)
END
GO

EXEC dbo.sp_MedicionesPorAnio 2026

-- 20 DESTACA
-- DESTACA
CREATE PROCEDURE dbo.sp_PrediccionesConfiables
    @ConfianzaMin DECIMAL(3,2)
AS
BEGIN
    SELECT p.Pre_ID AS IdPrediccion,
           fh.Fra_Nombre AS FranjaHoraria,
           p.Pre_NivelEstimadoDB AS NivelEstimadoDB,
           u.Umb_NivelMaximoDB AS UmbralMaximoDB,
           p.Pre_Confianza AS Confianza
    FROM Prediccion p
    JOIN Umbral u ON u.Pre_ID = p.Pre_ID
    JOIN FranjaHoraria fh ON fh.Fra_ID = u.Fra_ID
    WHERE u.Umb_Vigente = 1
      AND p.Pre_Confianza >= @ConfianzaMin
END
GO

EXEC dbo.sp_PrediccionesConfiables 0.85

-- 21
SELECT sd.Sed_Nombre AS Sede,
       e.Esp_Nombre AS Espacio,
       e.Esp_Capacidad AS Capacidad
FROM Espacio e
JOIN Sede sd ON sd.Sed_ID = e.Sed_ID
WHERE e.Esp_Capacidad > (
    SELECT AVG(e2.Esp_Capacidad * 1.0)
    FROM Espacio e2
    WHERE e2.Sed_ID = e.Sed_ID
)

-- 22
SELECT cn.Can_Nombre AS Canal,
       (SELECT COUNT(*)
        FROM Notificacion n
        WHERE n.Can_ID = cn.Can_ID
          AND n.Not_Enviada = 1) AS EnviosExitosos
FROM CanalNotificacion cn

-- 23
SELECT ms.Mod_Nombre AS Modelo,
       ms.Mod_Fabricante AS Fabricante,
       COUNT(s.Sen_ID) AS SensoresActivos
FROM ModeloSensor ms
JOIN Sensor s ON s.Mod_ID = ms.Mod_ID
WHERE s.Sen_Estado = 'ACTIVO'
  AND ms.Mod_RangoMaxDB >= 125
GROUP BY ms.Mod_ID, ms.Mod_Nombre, ms.Mod_Fabricante
HAVING COUNT(s.Sen_ID) >= 1

-- 24
CREATE PROCEDURE dbo.sp_IndicadoresPorSede
    @Sed_ID INT
AS
BEGIN
    SELECT e.Esp_Nombre AS Espacio,
           e.Esp_Estado AS EstadoEspacio,
           (SELECT COUNT(*)
            FROM DispositivoIndicador di
            WHERE di.Esp_ID = e.Esp_ID) AS TotalIndicadores
    FROM Espacio e
    WHERE e.Sed_ID = @Sed_ID
      AND e.Esp_Estado = 'ACTIVO'
END
GO

EXEC dbo.sp_IndicadoresPorSede 1

-- 25
CREATE OR ALTER PROCEDURE dbo.sp_ReporteEstadoAcustico
@FechaInicio DATETIME,
@FechaFin DATETIME
AS
BEGIN
SET NOCOUNT ON;
 
DECLARE @EspID INT, @EspNombre VARCHAR(50), @SedNombre VARCHAR(100), @Referencia INT;
DECLARE @TotalMed INT, @Promedio DECIMAL(5,2), @Maximo INT, @TotalAlertas INT;
DECLARE @Estado VARCHAR(20);
 
BEGIN TRY
IF @FechaInicio IS NULL OR @FechaFin IS NULL
THROW 50010, 'Las fechas de inicio y fin son obligatorias.', 1;
 
IF @FechaInicio > @FechaFin
THROW 50011, 'La fecha de inicio no puede ser mayor que la fecha de fin.', 1;
 
CREATE TABLE #Resumen (
Esp_ID INT,
Espacio VARCHAR(50),
Sede VARCHAR(100),
TotalMediciones INT,
PromedioDB DECIMAL(5,2),
MaximoDB INT,
TotalAlertas INT,
UmbralReferencialDB INT,
EstadoAcustico VARCHAR(20)
);
 
DECLARE cur_espacios CURSOR LOCAL FAST_FORWARD FOR
SELECT e.Esp_ID, e.Esp_Nombre, sd.Sed_Nombre, te.Tip_UmbralReferencialDB
FROM Espacio e
JOIN Sede sd ON sd.Sed_ID = e.Sed_ID
JOIN TipoEspacio te ON te.Tip_ID = e.Tip_ID
WHERE e.Esp_Estado = 'ACTIVO'
ORDER BY sd.Sed_Nombre, e.Esp_Nombre;
 
OPEN cur_espacios;
FETCH NEXT FROM cur_espacios INTO @EspID, @EspNombre, @SedNombre, @Referencia;
 
WHILE @@FETCH_STATUS = 0
BEGIN
SELECT @TotalMed = COUNT(m.Med_ID),
@Promedio = AVG(m.Med_NivelDB * 1.0),
@Maximo = MAX(m.Med_NivelDB)
FROM Sensor s
JOIN Medicion m ON m.Sen_ID = s.Sen_ID
WHERE s.Esp_ID = @EspID
AND m.Med_FechaHora BETWEEN @FechaInicio AND @FechaFin;
 
SELECT @TotalAlertas = COUNT(a.Ale_ID)
FROM Sensor s
JOIN Medicion m ON m.Sen_ID = s.Sen_ID
JOIN Alerta a ON a.Med_ID = m.Med_ID
WHERE s.Esp_ID = @EspID
AND m.Med_FechaHora BETWEEN @FechaInicio AND @FechaFin;
 
IF @TotalMed = 0
SET @Estado = 'SIN DATOS';
ELSE IF @Promedio > @Referencia
SET @Estado = 'CRITICO';
ELSE IF @Promedio >= @Referencia * 0.85
SET @Estado = 'PREVENTIVO';
ELSE
SET @Estado = 'NORMAL';
 
INSERT INTO #Resumen
VALUES (@EspID, @EspNombre, @SedNombre, @TotalMed, @Promedio, @Maximo,
@TotalAlertas, @Referencia, @Estado);
 
FETCH NEXT FROM cur_espacios INTO @EspID, @EspNombre, @SedNombre, @Referencia;
END
 
CLOSE cur_espacios;
DEALLOCATE cur_espacios;
 
SELECT Espacio, Sede, TotalMediciones, PromedioDB, MaximoDB,
TotalAlertas, UmbralReferencialDB, EstadoAcustico
FROM #Resumen
ORDER BY Sede, Espacio;
END TRY
BEGIN CATCH
IF CURSOR_STATUS('local', 'cur_espacios') >= 0
CLOSE cur_espacios;
IF CURSOR_STATUS('local', 'cur_espacios') >= -1
DEALLOCATE cur_espacios;
 
PRINT 'Error ' + CAST(ERROR_NUMBER() AS VARCHAR(10)) + ': ' + ERROR_MESSAGE();
THROW;
END CATCH
END;
GO

EXEC dbo.sp_ReporteEstadoAcustico '2026-03-01', '2026-03-31';
EXEC dbo.sp_ReporteEstadoAcustico '2026-04-01', '2026-03-01';   -- debe FALLAR (fechas invertidas)

-- 26
CREATE OR ALTER PROCEDURE dbo.sp_EspaciosConAlertasCriticas
@MinAlertas INT = 1
AS
BEGIN
SET NOCOUNT ON;
 
BEGIN TRY
IF @MinAlertas < 1
THROW 50020, 'El minimo de alertas debe ser mayor o igual a 1.', 1;
 
SELECT e.Esp_Nombre AS Espacio,
sd.Sed_Nombre AS Sede,
COUNT(a.Ale_ID) AS TotalAlertasCriticas,
MAX(m.Med_NivelDB) AS PicoDB
FROM Alerta a
JOIN TipoAlerta ta ON ta.TipA_ID = a.TipA_ID
JOIN Medicion m ON m.Med_ID = a.Med_ID
JOIN Sensor s ON s.Sen_ID = m.Sen_ID
JOIN Espacio e ON e.Esp_ID = s.Esp_ID
JOIN Sede sd ON sd.Sed_ID = e.Sed_ID
WHERE ta.TipA_PorcentajeUmbral >= 100
GROUP BY e.Esp_Nombre, sd.Sed_Nombre
HAVING COUNT(a.Ale_ID) >= @MinAlertas
AND MAX(m.Med_NivelDB) > (SELECT AVG(Med_NivelDB * 1.0) FROM Medicion)
ORDER BY TotalAlertasCriticas DESC, PicoDB DESC;
 
IF @@ROWCOUNT = 0
PRINT 'No se encontraron espacios con el minimo de alertas indicado.';
END TRY
BEGIN CATCH
PRINT 'Error ' + CAST(ERROR_NUMBER() AS VARCHAR(10)) + ': ' + ERROR_MESSAGE();
THROW;
END CATCH
END;
GO

EXEC dbo.sp_EspaciosConAlertasCriticas @MinAlertas = 1;
EXEC dbo.sp_EspaciosConAlertasCriticas @MinAlertas = 2;
EXEC dbo.sp_EspaciosConAlertasCriticas @MinAlertas = 0;     	-- debe FALLAR

-- trigger
IF OBJECT_ID('dbo.Alerta_Historial', 'U') IS NULL
BEGIN
CREATE TABLE Alerta_Historial (
His_ID INT IDENTITY(1,1) PRIMARY KEY,
Ale_ID INT NOT NULL,
His_EstadoAnterior VARCHAR(20) NOT NULL,
His_EstadoNuevo VARCHAR(20) NOT NULL,
His_FechaCambio DATETIME NOT NULL DEFAULT GETDATE(),
His_Usuario VARCHAR(100) NOT NULL DEFAULT SUSER_SNAME(),
 
FOREIGN KEY (Ale_ID) REFERENCES Alerta(Ale_ID)
);
END
GO
 
CREATE OR ALTER TRIGGER trg_Alerta_Historial
ON Alerta
AFTER UPDATE
AS
BEGIN
SET NOCOUNT ON;
 
IF NOT UPDATE(Ale_Estado)
RETURN;
 
INSERT INTO Alerta_Historial (Ale_ID, His_EstadoAnterior, His_EstadoNuevo)
SELECT i.Ale_ID, d.Ale_Estado, i.Ale_Estado
FROM inserted i
JOIN deleted d ON d.Ale_ID = i.Ale_ID
WHERE i.Ale_Estado <> d.Ale_Estado;
END;
GO

-- Prueba 1 (historico): cambia el estado de la alerta 1 y revisa el historial
UPDATE Alerta
SET Ale_Estado = 'ATENDIDA', Ale_FechaAtencion = GETDATE()
WHERE Ale_ID = 1;
 
SELECT * FROM Alerta_Historial;
GO
