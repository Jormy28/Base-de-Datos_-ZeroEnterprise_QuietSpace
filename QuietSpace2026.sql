CREATE DATABASE QuietSpace2026;
GO

USE QuietSpace2026;
GO

CREATE TABLE Sede (
    Sed_ID INT IDENTITY(1,1) PRIMARY KEY,
    Sed_Nombre VARCHAR(100) NOT NULL,
    Sed_Direccion VARCHAR(150) NOT NULL,
    Sed_Distrito VARCHAR(50) NOT NULL,
    Sed_Estado VARCHAR(20) NOT NULL DEFAULT 'ACTIVA'
);

CREATE TABLE Rol (
    Rol_ID INT IDENTITY(1,1) PRIMARY KEY,
    Rol_Nombre VARCHAR(30) NOT NULL UNIQUE,
    Rol_Descripcion VARCHAR(200) NOT NULL
);

CREATE TABLE TipoEspacio (
    Tip_ID INT IDENTITY(1,1) PRIMARY KEY,
    Tip_Nombre VARCHAR(30) NOT NULL UNIQUE,
    Tip_Descripcion VARCHAR(200) NOT NULL,
    Tip_UmbralReferencialDB INT NOT NULL,
    Tip_Estado VARCHAR(20) NOT NULL DEFAULT 'ACTIVO'
);

CREATE TABLE ModeloSensor (
    Mod_ID INT IDENTITY(1,1) PRIMARY KEY,
    Mod_Nombre VARCHAR(50) NOT NULL UNIQUE,
    Mod_Fabricante VARCHAR(50) NOT NULL,
    Mod_RangoMinDB INT NOT NULL,
    Mod_RangoMaxDB INT NOT NULL,
    Mod_PrecisionDB DECIMAL(3,1) NOT NULL,
    Mod_FrecuenciaMuestreoSeg INT NOT NULL,
    Mod_Estado VARCHAR(20) NOT NULL DEFAULT 'ACTIVO'
);

CREATE TABLE FranjaHoraria (
    Fra_ID INT IDENTITY(1,1) PRIMARY KEY,
    Fra_Nombre VARCHAR(20) NOT NULL UNIQUE,
    Fra_HoraInicio TIME NOT NULL,
    Fra_HoraFin TIME NOT NULL
);

CREATE TABLE TipoAlerta (
    TipA_ID INT IDENTITY(1,1) PRIMARY KEY,
    TipA_Nombre VARCHAR(30) NOT NULL,
    TipA_Descripcion VARCHAR(200) NOT NULL,
    TipA_PorcentajeUmbral INT NOT NULL,
    TipoA_Estado VARCHAR(20) NOT NULL
);

CREATE TABLE CanalNotificacion (
    Can_ID INT IDENTITY(1,1) PRIMARY KEY,
    Can_Nombre VARCHAR(30) NOT NULL,
    Can_Descripcion VARCHAR(200) NULL,
    Can_Estado VARCHAR(20) NOT NULL
);

--foraneas

CREATE TABLE Usuario (
    Usu_ID INT IDENTITY(1,1) PRIMARY KEY,
    Usu_CodigoInsti VARCHAR(20) NOT NULL UNIQUE,
    Usu_Nombre VARCHAR(100) NOT NULL,
    Usu_Apellido VARCHAR(100) NOT NULL,
    Usu_Correo VARCHAR(100) NOT NULL UNIQUE,
    Usu_Contrasena VARCHAR(255) NOT NULL,
    Usu_FechaRegistro DATETIME NOT NULL,
    Usu_Estado VARCHAR(20) NOT NULL DEFAULT 'ACTIVO',
    Rol_ID INT NOT NULL,

    FOREIGN KEY (Rol_ID) REFERENCES Rol(Rol_ID)
);

CREATE TABLE Espacio (
    Esp_ID INT IDENTITY(1,1) PRIMARY KEY,
    Esp_Nombre VARCHAR(50) NOT NULL,
    Esp_Capacidad INT NOT NULL,
    Esp_Estado VARCHAR(20) NOT NULL DEFAULT 'ACTIVO',
    Sed_ID INT NOT NULL,
    Tip_ID INT NOT NULL,

    FOREIGN KEY (Sed_ID) REFERENCES Sede(Sed_ID),
    FOREIGN KEY (Tip_ID) REFERENCES TipoEspacio(Tip_ID)
);

CREATE TABLE Prediccion (
    Pre_ID INT IDENTITY(1,1) PRIMARY KEY,
    Pre_FechaObjetivo DATETIME NOT NULL,
    Pre_NivelEstimadoDB INT NOT NULL,
    Pre_Confianza DECIMAL(3,2) NOT NULL,
    Pre_ModeloVersion VARCHAR(20) NOT NULL,
    Pre_FechaGeneracion DATETIME NOT NULL
);

CREATE TABLE Asignacion_Espacio (
    AsE_ID INT IDENTITY(1,1) PRIMARY KEY,
    AsE_FechaInicio DATETIME NOT NULL,
    AsE_FechaFin DATETIME NULL,
    AsE_Estado VARCHAR(20) NOT NULL DEFAULT 'VIGENTE',
    Usu_ID INT NOT NULL,
    Esp_ID INT NOT NULL,

    FOREIGN KEY (Usu_ID) REFERENCES Usuario(Usu_ID),
    FOREIGN KEY (Esp_ID) REFERENCES Espacio(Esp_ID)
);

CREATE TABLE Sensor (
    Sen_ID INT IDENTITY(1,1) PRIMARY KEY,
    Sen_CodigoSerie VARCHAR(50) NOT NULL UNIQUE,
    Sen_FechaInstalacion DATETIME NOT NULL,
    Sen_Estado VARCHAR(20) NOT NULL DEFAULT 'ACTIVO',
    Esp_ID INT NOT NULL,
    Mod_ID INT NOT NULL,

    FOREIGN KEY (Esp_ID) REFERENCES Espacio(Esp_ID),
    FOREIGN KEY (Mod_ID) REFERENCES ModeloSensor(Mod_ID)
);

CREATE TABLE Umbral (
    Umb_ID INT IDENTITY(1,1) PRIMARY KEY,
    Umb_NivelMaximoDB INT NOT NULL,
    Umb_Origen VARCHAR(10) NOT NULL,
    Umb_FechaCalculo DATETIME NOT NULL,
    Umb_Vigente BIT NOT NULL DEFAULT 1,
    Fra_ID INT NOT NULL,
    Pre_ID INT NOT NULL,

    FOREIGN KEY (Fra_ID) REFERENCES FranjaHoraria(Fra_ID),
    FOREIGN KEY (Pre_ID) REFERENCES Prediccion(Pre_ID)
);


CREATE TABLE Medicion (
    Med_ID INT IDENTITY(1,1) PRIMARY KEY,
    Med_NivelDB INT NOT NULL,
    Med_FechaHora DATETIME NOT NULL,
    Sen_ID INT NOT NULL,
    Umb_ID INT NOT NULL,

    FOREIGN KEY (Sen_ID) REFERENCES Sensor(Sen_ID),
    FOREIGN KEY (Umb_ID) REFERENCES Umbral(Umb_ID)
);

CREATE TABLE Mantenimiento (
    Man_ID INT IDENTITY(1,1) PRIMARY KEY,
    Man_Tipo VARCHAR(30) NOT NULL,
    Man_FechaProgramada DATETIME NOT NULL,
    Man_FechaRealizada DATETIME NULL,
    Man_Estado VARCHAR(20) NOT NULL,
    Man_Observacion VARCHAR(200) NULL,
    Sen_ID INT NOT NULL,

    FOREIGN KEY (Sen_ID) REFERENCES Sensor(Sen_ID),

    CHECK (Man_Tipo IN ('INSTALACION', 'REVISION', 'REPARACION'))
);

CREATE TABLE DispositivoIndicador (
    Dis_ID INT IDENTITY(1,1) PRIMARY KEY,
    Dis_Tipo VARCHAR(20) NOT NULL,
    Dis_CodigoSerie VARCHAR(50) NOT NULL,
    Dis_FechaInstalacin DATETIME NOT NULL,
    Dis_Estado VARCHAR(20) NOT NULL,
    Esp_ID INT NOT NULL,

    FOREIGN KEY (Esp_ID) REFERENCES Espacio(Esp_ID)
);

CREATE TABLE Alerta (
    Ale_ID INT IDENTITY(1,1) PRIMARY KEY,
    Ale_FechaHoraGeneracion DATETIME NOT NULL,
    Ale_Estado VARCHAR(20) NOT NULL DEFAULT 'PENDIENTE',
    Ale_FechaAtencion DATETIME NULL,
    Med_ID INT NOT NULL,
    TipA_ID INT NOT NULL,

    FOREIGN KEY (Med_ID) REFERENCES Medicion(Med_ID),
    FOREIGN KEY (TipA_ID) REFERENCES TipoAlerta(TipA_ID)
);

CREATE TABLE Reporte (
    Rep_ID INT IDENTITY(1,1) PRIMARY KEY,
    Rep_TipoPeriodo VARCHAR(10) NOT NULL,
    Rep_FechaInicio DATETIME NOT NULL,
    Rep_FechaFin DATETIME NOT NULL,
    Rep_NivelPromedioDB DECIMAL(5,2) NOT NULL,
    Rep_NivelMaximoDB INT NOT NULL,
    Rep_TotalAlertas INT NOT NULL DEFAULT 0,
    Rep_FechaGeneracion DATETIME NOT NULL,
    AsE_ID INT NOT NULL,

    FOREIGN KEY (AsE_ID) REFERENCES Asignacion_Espacio(AsE_ID)
);

CREATE TABLE Notificacion (
    Not_ID INT IDENTITY(1,1) PRIMARY KEY,
    Not_FechaEnvio DATETIME NOT NULL,
    Not_Enviada BIT NOT NULL DEFAULT 0,
    Ale_ID INT NOT NULL,
    Can_ID INT NOT NULL,

    FOREIGN KEY (Ale_ID) REFERENCES Alerta(Ale_ID),
    FOREIGN KEY (Can_ID) REFERENCES CanalNotificacion(Can_ID)
);

CREATE TABLE SesionClase (
    Ses_ID INT IDENTITY(1,1) PRIMARY KEY,
    Ses_Nombre VARCHAR(100) NULL,
    Ses_FechaHoraInicio DATETIME NULL,
    Ses_FechaHoraFin DATETIME NULL,
    Ses_Estado VARCHAR(20) NULL,
    AsE_ID INT NOT NULL,

    FOREIGN KEY (AsE_ID) REFERENCES Asignacion_Espacio(AsE_ID)
);

GO