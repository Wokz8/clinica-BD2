CREATE DATABASE CLINICA_NEWAGE
go
use CLINICA_NEWAGE
set dateformat DMY
go
-- Tabla Paciente
CREATE TABLE Paciente (
    PacienteID INT IDENTITY(1,1) PRIMARY KEY,
    Nombre NVARCHAR(100),
    FechaNacimiento DATE,
    Genero CHAR(1),
    ObraSocial NVARCHAR(100),
    Email NVARCHAR(100),
    Telefono NVARCHAR(30)
);
go
-- Tabla Profesional
CREATE TABLE Profesional (
    ProfesionalID INT IDENTITY(1,1) PRIMARY KEY,
    Nombre NVARCHAR(100),
    Especialidad NVARCHAR(100),
    Matricula NVARCHAR(20),
    Honorarios DECIMAL(10,2),
    Activo BIT
);
go
-- Tabla Turno
CREATE TABLE Turno (
    TurnoID INT IDENTITY(1,1) PRIMARY KEY,
    FechaHora DATETIME,
    PacienteID INT FOREIGN KEY REFERENCES Paciente(PacienteID),
    ProfesionalID INT FOREIGN KEY REFERENCES Profesional(ProfesionalID),
    Estado NVARCHAR(20) CHECK (Estado IN ('Agendado', 'Cancelado', 'Realizado'))
);
Go

-- Tabla Consulta
CREATE TABLE Consulta (
    ConsultaID INT IDENTITY(1,1) PRIMARY KEY,
    TurnoID INT FOREIGN KEY REFERENCES Turno(TurnoID),
    Diagnostico NVARCHAR(255),
    Recomendaciones NVARCHAR(255),
    Receta TEXT,
    Fecha DATE
);
Go

-- Tabla Producto
CREATE TABLE Producto (
    ProductoID INT IDENTITY(1,1) PRIMARY KEY,
    Nombre NVARCHAR(100),
    Tipo NVARCHAR(50) CHECK (Tipo IN ('Farmaceutico', 'Natural', 'Suplemento')),
    Stock INT,
    Precio DECIMAL(10,2),
    Activo BIT
);
Go

-- Tabla Venta
CREATE TABLE Venta (
    VentaID INT IDENTITY(1,1) PRIMARY KEY,
    FechaVenta DATE,
    PacienteID INT FOREIGN KEY REFERENCES Paciente(PacienteID),
    Total DECIMAL(10,2)
);
go
-- Tabla DetalleVenta
CREATE TABLE DetalleVenta (
    DetalleID INT IDENTITY(1,1) PRIMARY KEY,
    VentaID INT FOREIGN KEY REFERENCES Venta(VentaID),
    ProductoID INT FOREIGN KEY REFERENCES Producto(ProductoID),
    Cantidad INT,
    PrecioUnitario DECIMAL(10,2)
);
Go





-- Tabla TerapiasAlternativas
CREATE TABLE TerapiasAlternativas (
    TerapiaID INT IDENTITY(1,1) PRIMARY KEY,
    TipoTerapia NVARCHAR(50),
    Nombre NVARCHAR(100),
    Descripcion TEXT,
    Costo DECIMAL(10,2)
);
go
-- Tabla TerapiasAlternasAplicadas
CREATE TABLE TerapiasAlternasAplicadas (
    TerapiaAplicadaID INT IDENTITY(1,1) PRIMARY KEY,
    TerapiaID INT FOREIGN KEY REFERENCES TerapiasAlternativas(TerapiaID),
    PacienteID INT FOREIGN KEY REFERENCES Paciente(PacienteID),
    ProfesionalID INT FOREIGN KEY REFERENCES Profesional(ProfesionalID),
    FechaInicio DATE,
    Frecuencia NVARCHAR(30),
    DescripcionTratamientoEspecifico TEXT,
    Costo DECIMAL(10,2)
);
go

CREATE TABLE AuditoriaTurnosCancelados (
    AuditoriaID INT IDENTITY(1,1) PRIMARY KEY,
    TurnoID INT NOT NULL,
    PacienteID INT,
    ProfesionalID INT,
    FechaIntento DATETIME DEFAULT GETDATE(),
    UsuarioSistema NVARCHAR(100) DEFAULT SYSTEM_USER,
    Motivo NVARCHAR(255)
);
Go

--INDICES

USE CLINICA_NEWAGE;
GO


CREATE INDEX IX_Turno_PacienteID ON Turno(PacienteID);
CREATE INDEX IX_Turno_ProfesionalID ON Turno(ProfesionalID);
CREATE INDEX IX_Turno_FechaHora ON Turno(FechaHora);


CREATE INDEX IX_Consulta_TurnoID ON Consulta(TurnoID);
CREATE INDEX IX_Consulta_Diagnostico ON Consulta(Diagnostico);
CREATE INDEX IX_Consulta_Fecha ON Consulta(Fecha);


CREATE INDEX IX_Paciente_Nombre ON Paciente(Nombre);
CREATE INDEX IX_Paciente_Email ON Paciente(Email);
CREATE INDEX IX_Paciente_Telefono ON Paciente(Telefono);


CREATE INDEX IX_Profesional_Especialidad ON Profesional(Especialidad);
CREATE INDEX IX_Profesional_Honorarios ON Profesional(Honorarios);
CREATE INDEX IX_Profesional_Activo ON Profesional(Activo);


CREATE INDEX IX_Producto_Tipo ON Producto(Tipo);
CREATE INDEX IX_Producto_Nombre ON Producto(Nombre);
CREATE INDEX IX_Producto_Stock ON Producto(Stock);



CREATE INDEX IX_Venta_PacienteID ON Venta(PacienteID);
CREATE INDEX IX_Venta_FechaVenta ON Venta(FechaVenta);
CREATE INDEX IX_DetalleVenta_VentaID ON DetalleVenta(VentaID);
CREATE INDEX IX_DetalleVenta_ProductoID ON DetalleVenta(ProductoID);

CREATE INDEX IX_TerapiasAplicadas_PacienteID ON TerapiasAlternasAplicadas(PacienteID);
CREATE INDEX IX_TerapiasAplicadas_ProfesionalID ON TerapiasAlternasAplicadas(ProfesionalID);
CREATE INDEX IX_TerapiasAplicadas_TerapiaID ON TerapiasAlternasAplicadas(TerapiaID);
CREATE INDEX IX_TerapiasAplicadas_FechaInicio ON TerapiasAlternasAplicadas(FechaInicio);

CREATE INDEX IX_AuditoriaTurnosCancelados_TurnoID ON AuditoriaTurnosCancelados(TurnoID);



-- =====================================
-- DATOS DE PRUEBA   https://chatgpt.com/share/68f851c6-e984-8007-ab14-c847043023e7
-- =====================================

-- PACIENTES
INSERT INTO Paciente (Nombre, FechaNacimiento, Genero, ObraSocial, Email, Telefono)
VALUES
('Mariana López', '1990-05-14', 'F', 'Medicare Plus', 'mariana.lopez@example.com', '+598 94 234 567'),
('Santiago Pérez', '1985-11-22', 'M', 'Salud Total', 'santiago.perez@example.com', '+598 93 876 234'),
('Lucía Fernández', '1993-02-09', 'F', 'Blue Health', 'lucia.fernandez@example.com', '+598 92 456 321'),
('Diego Rodríguez', '1978-08-30', 'M', 'Vida Sana', 'diego.rodriguez@example.com', '+598 95 789 432'),
('Carla Silva', '2000-03-17', 'F', 'Asistir Salud', 'carla.silva@example.com', '+598 91 654 987'),
('Joaquín Torres', '1995-07-25', 'M', 'Medicar', 'joaquin.torres@example.com', '+598 98 112 233'),
('Valentina Gómez', '1988-01-05', 'F', 'Mutual Central', 'valentina.gomez@example.com', '+598 99 223 344'),
('Andrés Castro', '1972-09-10', 'M', 'Blue Health', 'andres.castro@example.com', '+598 94 332 211'),
('Camila Duarte', '1999-04-12', 'F', 'Salud Total', 'camila.duarte@example.com', '+598 96 443 122'),
('Martín Méndez', '1983-12-02', 'M', 'Vida Sana', 'martin.mendez@example.com', '+598 97 554 233');




--PROFESIONALES
INSERT INTO Profesional (Nombre, Especialidad, Matricula, Honorarios, Activo)
VALUES
('Dra. Laura Benítez', 'Medicina Alopática', 'MA-1023', 1800.00, 1),
('Dr. Andrés Molina', 'Terapia Neural', 'TN-1145', 2200.00, 1),
('Lic. Julieta Cabrera', 'Osteopatía', 'OS-0987', 2000.00, 1),
('Dra. Verónica López', 'Medicina Biorreguladora', 'MB-1209', 2500.00, 1),
('Prof. Esteban García', 'Yoga Terapéutico', 'YT-0784', 1500.00, 1),
('Lic. Romina Duarte', 'Reiki', 'RK-0666', 1300.00, 1),
('Dra. Natalia Acosta', 'Naturopatía', 'NT-0932', 2100.00, 1),
('Dr. Fernando Paredes', 'Homeopatía', 'HP-1050', 1900.00, 1),
('Lic. Claudia Méndez', 'Medicina Tradicional China', 'MTC-0895', 2300.00, 1),
('Dra. Patricia Silva', 'Aromaterapia Científica', 'AC-0771', 1700.00, 1),
('Dr. Juan Gómez', 'Medicina Alopática', 'MA-2025', 2500.00, 1),  
('Dra. Ana Ruiz', 'Medicina Alopática', 'MA-2026', 1800.00, 1),  
('Dr. Carlos Méndez', 'Osteopatía', 'OS-2027', 2200.00, 1),      
('Lic. Laura Torres', 'Osteopatía', 'OS-2028', 2000.00, 1);      


SELECT * FROM TURNO

-- TURNOS
INSERT INTO Turno (FechaHora, PacienteID, ProfesionalID, Estado)
VALUES
('12/01/2024 09:00', 1, 2, 'Realizado'),     -- Medicina Alopática
('20/01/2024 11:00', 2, 3, 'Realizado'),     -- Terapia Neural
('03/02/2024 10:30', 3, 4, 'Agendado'),      -- Osteopatía
('18/02/2024 15:00', 4, 5, 'Realizado'),     -- Medicina Biorreguladora
('05/03/2024 09:30', 5, 6, 'Cancelado'),     -- Yoga terapéutico
('19/03/2024 14:00', 6, 7, 'Realizado'),     -- Reiki
('02/04/2024 16:00', 7, 8, 'Agendado'),      -- Naturopatía
('18/04/2024 10:00', 8, 9, 'Realizado'),     -- Homeopatía
('01/05/2024 13:00', 9, 10, 'Cancelado'),    -- Medicina Tradicional China
('17/05/2024 08:30', 10, 1, 'Realizado'),    -- Aromaterapia Científica

('10/06/2024 10:00', 1, 3, 'Agendado'),      -- Terapia Neural
('25/06/2024 14:30', 2, 4, 'Realizado'),     -- Osteopatía
('08/07/2024 09:00', 3, 5, 'Agendado'),      -- Medicina Biorreguladora
('22/07/2024 11:15', 4, 6, 'Cancelado'),     -- Yoga
('05/08/2024 15:00', 5, 7, 'Realizado'),     -- Reiki
('19/08/2024 16:30', 6, 8, 'Realizado'),     -- Naturopatía
('04/09/2024 09:45', 7, 9, 'Agendado'),      -- Homeopatía
('20/09/2024 12:00', 8, 10, 'Realizado'),    -- Medicina Tradicional China
('05/10/2024 08:00', 9, 1, 'Cancelado'),     -- Aromaterapia
('21/10/2024 10:30', 10, 2, 'Realizado'),    -- Medicina Alopática

('10/01/2025 09:15', 1, 4, 'Agendado'),      -- Osteopatía
('28/01/2025 11:00', 2, 5, 'Realizado'),     -- Medicina Biorreguladora
('12/02/2025 14:30', 3, 6, 'Cancelado'),     -- Yoga
('25/02/2025 09:45', 4, 7, 'Agendado'),      -- Reiki
('13/03/2025 15:00', 5, 8, 'Realizado'),     -- Naturopatía
('27/03/2025 10:30', 6, 9, 'Realizado'),     -- Homeopatía
('10/04/2025 13:15', 7, 10, 'Agendado'),     -- Medicina Tradicional China
('24/04/2025 08:45', 8, 1, 'Realizado'),     -- Aromaterapia
('09/05/2025 11:30', 9, 2, 'Cancelado'),     -- Medicina Alopática
('23/05/2025 09:00', 10, 3, 'Realizado');    -- Terapia Neural
GO








-- CONSULTAS
INSERT INTO Consulta (TurnoID, Diagnostico, Recomendaciones, Receta, Fecha)
VALUES
(1, 'Dolor lumbar leve', 'Realizar ejercicios de estiramiento y mantener postura correcta', 'Ibuprofeno 400mg cada 8h por 5 días', '12/01/2024'),
(2, 'Migraña recurrente', 'Evitar estrés y mantener hidratación constante', 'Paracetamol 500mg según necesidad', '20/01/2024'),
(3, 'Tensión cervical', 'Masajes osteopáticos y ejercicios de relajación', 'Ninguna', '03/02/2024'),
(4, 'Fatiga crónica', 'Tomar descansos frecuentes y alimentación equilibrada', 'Suplemento vitamínico diario', '18/02/2024'),
(5, 'Estrés leve', 'Practicar yoga 3 veces por semana', 'Té de manzanilla por la noche', '05/03/2024'),
(6, 'Ansiedad moderada', 'Sesiones de Reiki semanales', 'Técnicas de respiración guiada', '19/03/2024'),
(7, 'Alergias estacionales', 'Evitar exposición a alérgenos', 'Homeopatía según indicación', '02/04/2024'),
(8, 'Insomnio ocasional', 'Rutina de relajación antes de dormir', 'Infusión de hierbas calmantes', '18/04/2024'),
(9, 'Dolor articular leve', 'Ejercicios de movilidad y fisioterapia', 'Analgesico tópico según necesidad', '01/05/2024'),
(10, 'Estrés y ansiedad', 'Meditación diaria y aromaterapia', 'Aceite esencial de lavanda', '17/05/2024'),

(11, 'Dolor lumbar moderado', 'Masajes y ejercicios de estiramiento', 'Ibuprofeno 600mg cada 8h', '10/06/2024'),
(12, 'Tensión cervical', 'Osteopatía y pausas activas', 'Ninguna', '25/06/2024'),
(13, 'Fatiga y estrés', 'Alimentación balanceada y terapia de relajación', 'Suplementos vitamínicos', '08/07/2024'),
(14, 'Dolor de cabeza frecuente', 'Yoga 2-3 veces por semana', 'Paracetamol 500mg', '22/07/2024'),
(15, 'Ansiedad', 'Sesiones de Reiki y respiración profunda', 'Té de hierbas relajantes', '05/08/2024'),
(16, 'Trastornos digestivos leves', 'Naturopatía y dieta ligera', 'Suplemento probiótico', '19/08/2024'),
(17, 'Dolor articular', 'Homeopatía y ejercicios suaves', 'Remedio homeopático indicado', '04/09/2024'),
(18, 'Insomnio frecuente', 'Rutina de sueño y meditación', 'Infusión de hierbas calmantes', '20/09/2024'),
(19, 'Dolor de espalda', 'Aromaterapia y estiramientos', 'Aceite esencial de romero', '05/10/2024'),
(20, 'Estrés laboral', 'Mindfulness diario y yoga', 'Aceite esencial de lavanda', '21/10/2024'),

(21, 'Dolor lumbar leve', 'Osteopatía semanal y estiramientos', 'Ibuprofeno 400mg', '10/01/2025'),
(22, 'Fatiga crónica', 'Alimentación balanceada y ejercicios suaves', 'Suplemento vitamínico', '28/01/2025'),
(23, 'Ansiedad', 'Yoga y respiración profunda', 'Infusión relajante', '12/02/2025'),
(24, 'Dolor de cuello', 'Reiki y masajes', 'Té de manzanilla', '25/02/2025'),
(25, 'Trastornos digestivos', 'Naturopatía y dieta ligera', 'Probióticos', '13/03/2025'),
(26, 'Dolor articular', 'Homeopatía y ejercicios suaves', 'Remedio homeopático', '27/03/2025'),
(27, 'Estrés y ansiedad', 'Meditación diaria', 'Aceite esencial de lavanda', '10/04/2025'),
(28, 'Insomnio', 'Rutina de sueño y aromaterapia', 'Infusión relajante', '24/04/2025'),
(29, 'Dolor lumbar', 'Ejercicios y estiramientos', 'Ibuprofeno 400mg según necesidad', '09/05/2025'),
(30, 'Migraña leve', 'Terapia neural y relajación', 'Paracetamol 500mg según necesidad', '23/05/2025');
GO


-- VENTAS
INSERT INTO Venta (FechaVenta, PacienteID, Total)
VALUES
('2024-03-15', 1, 1250.00),
('2024-05-02', 2, 890.50),
('2024-07-20', 3, 1750.00),
('2024-09-12', 4, 2100.00),
('2024-12-03', 5, 1340.00),
('2025-01-18', 6, 980.00),
('2025-03-27', 7, 1560.75),
('2025-05-09', 8, 2430.00),
('2025-07-25', 9, 1875.00),
('2025-10-05', 10, 2210.50),
('2024-02-10', 3, 1100.00),
('2024-04-28', 6, 1920.50),
('2024-06-16', 1, 1450.00),
('2024-08-09', 9, 830.00),
('2024-11-21', 5, 1675.00),
('2025-02-14', 2, 1200.00),
('2025-04-30', 8, 990.00),
('2025-06-22', 4, 2130.00),
('2025-08-18', 10, 1785.50),
('2025-09-29', 7, 1540.00),
('2024-01-19', 4, 970.00),
('2024-03-08', 8, 1860.50),
('2024-05-25', 2, 1345.00),
('2024-07-11', 10, 2050.00),
('2024-10-02', 6, 990.00),
('2025-01-05', 9, 1725.00),
('2025-03-12', 3, 1580.00),
('2025-05-17', 7, 2240.00),
('2025-08-03', 5, 1190.50),
('2025-10-10', 1, 1880.00);
GO


SELECT * FROM Venta


--DETALLEVENTA
INSERT INTO DetalleVenta (VentaID, ProductoID, Cantidad, PrecioUnitario)
VALUES
(1, 1, 2, 250.00),   -- Ibuprofeno
(2, 2, 3, 200.00),   -- Paracetamol
(3, 3, 1, 1500.00),  -- Terapia Neural
(4, 4, 1, 1750.00),  -- Osteopatía
(5, 5, 2, 500.00),   -- Suplemento Vitaminico
(6, 6, 1, 800.00),   -- Clase de Yoga
(7, 7, 2, 950.00),   -- Sesión de Reiki
(8, 8, 1, 850.00),   -- Homeopatía
(9, 9, 1, 1800.00),  -- Medicina Tradicional China
(10, 10, 1, 900.00), -- Aromaterapia Científica

(11, 1, 1, 250.00),
(12, 3, 1, 1500.00),
(13, 4, 1, 1750.00),
(14, 5, 2, 500.00),
(15, 6, 1, 800.00),
(16, 7, 1, 950.00),
(17, 8, 2, 850.00),
(18, 9, 1, 1800.00),
(19, 10, 1, 900.00),
(20, 2, 3, 200.00),

(21, 1, 1, 250.00),
(22, 5, 1, 500.00),
(23, 6, 2, 800.00),
(24, 7, 1, 950.00),
(25, 8, 1, 850.00),
(26, 9, 1, 1800.00),
(27, 10, 1, 900.00),
(28, 3, 2, 1500.00),
(29, 4, 1, 1750.00),
(30, 2, 1, 200.00);
GO






--PRODUCTOS
INSERT INTO Producto (Nombre, Tipo, Stock, Precio, Activo)
VALUES
('Ibuprofeno', 'Farmaceutico', 50, 250.00, 1),                
('Paracetamol', 'Farmaceutico', 60, 200.00, 1),               
('Terapia Neural Sesión', 'Natural', 30, 1500.00, 1),         
('Osteopatía Sesión', 'Natural', 25, 1750.00, 1),            
('Suplemento Vitaminico', 'Suplemento', 40, 500.00, 1),       
('Clase de Yoga', 'Natural', 35, 800.00, 1),                  
('Sesión de Reiki', 'Natural', 20, 950.00, 1),                
('Homeopatía Individual', 'Natural', 30, 850.00, 1),          
('Medicina Tradicional China', 'Natural', 25, 1800.00, 1),    
('Aromaterapia Científica', 'Natural', 30, 900.00, 1);         
GO



SELECT * FROM PRODUCTO

--Terapias alternativas
INSERT INTO TerapiasAlternativas (TipoTerapia, Nombre, Descripcion, Costo)
VALUES
('Reiki', 'Sesión de Reiki Energético', 'Terapia de canalización de energía universal para equilibrar el cuerpo físico y emocional.', 1200.00),
('Yoga', 'Clase de Yoga Terapéutico', 'Sesión enfocada en posturas suaves y respiración consciente para reducir el estrés y mejorar la movilidad.', 1000.00),
('Medicina Tradicional China', 'Sesión de Acupuntura', 'Aplicación de agujas finas en puntos específicos del cuerpo para restaurar el flujo energético.', 1500.00),
('Terapia Neural', 'Aplicación de Terapia Neural', 'Infiltraciones con procaína en puntos específicos del sistema nervioso para aliviar dolores crónicos.', 2000.00),
('Osteopatía', 'Sesión de Osteopatía Estructural', 'Tratamiento manual para corregir disfunciones del sistema músculo-esquelético.', 1800.00),
('Aromaterapia Científica', 'Terapia con Aceites Esenciales', 'Uso de aceites esenciales con base científica para mejorar la salud emocional y física.', 1100.00),
('Medicina Biorreguladora', 'Sesión de Regulación Celular', 'Uso de medicamentos biorreguladores para estimular la autorregulación del organismo.', 2200.00),
('Naturopatía', 'Consulta Naturopática Integral', 'Evaluación completa del estado del paciente con orientación en nutrición, fitoterapia y hábitos saludables.', 1700.00),
('Homeopatía', 'Sesión de Homeopatía Personalizada', 'Tratamiento con preparados homeopáticos adaptados al perfil energético del paciente.', 1600.00),
('Meditación', 'Sesión Guiada de Meditación', 'Ejercicio de atención plena guiado para reducir la ansiedad y mejorar la concentración.', 900.00);


-- TERAPIAS APLICADAS
INSERT INTO TerapiasAlternasAplicadas (TerapiaID, PacienteID, ProfesionalID, FechaInicio, Frecuencia, DescripcionTratamientoEspecifico, Costo)
VALUES
(1, 1, 6, '05/10/2025', 'Semanal', 'Sesiones enfocadas en equilibrio energético y relajación profunda.', 1200.00),
(2, 2, 5, '06/10/2025', 'Dos veces por semana', 'Clases terapéuticas orientadas a mejorar la flexibilidad y la respiración.', 1000.00),
(3, 3, 9, '07/10/2025', 'Semanal', 'Tratamiento con acupuntura para reducir el estrés y mejorar la digestión.', 1500.00),
(4, 4, 2, '08/10/2025', 'Quincenal', 'Aplicación de procaína en puntos específicos para aliviar dolor lumbar crónico.', 2000.00),
(5, 5, 3, '09/10/2025', 'Semanal', 'Sesiones de osteopatía enfocadas en columna cervical y dorsolumbar.', 1800.00),
(6, 6, 10, '10/10/2025', 'Semanal', 'Aromaterapia con aceites esenciales de lavanda y menta para ansiedad leve.', 1100.00),
(7, 7, 4, '11/10/2025', 'Cada 10 días', 'Sesiones con medicamentos biorreguladores para mejorar la función inmunológica.', 2200.00),
(8, 8, 7, '12/10/2025', 'Mensual', 'Consulta naturopática con énfasis en dieta antiinflamatoria y fitoterapia.', 1700.00),
(9, 9, 8, '13/10/2025', 'Semanal', 'Tratamiento homeopático adaptado al perfil emocional del paciente.', 1600.00),
(10, 10, 5, '14/10/2025', 'Semanal', 'Sesiones guiadas de meditación para control del estres y mejora del sueño.', 900.00);

--QUERY 1
SELECT DISTINCT p.*
FROM Paciente p
WHERE EXISTS (            
    SELECT 1
    FROM Consulta c
    JOIN Turno t ON t.TurnoID = c.TurnoID
    WHERE t.PacienteID = p.PacienteID
      AND EXISTS (   
          SELECT 1
          FROM Venta v
          JOIN DetalleVenta dv ON dv.VentaID = v.VentaID
          JOIN Producto pr     ON pr.ProductoID = dv.ProductoID
          WHERE v.PacienteID = p.PacienteID
            AND pr.Tipo = 'Natural'
            AND v.FechaVenta > c.Fecha
      )
);


--QUERY 2
SELECT 
    pr.Tipo AS TipoProducto,
    pr.Nombre AS NombreProducto,
    SUM(dv.Cantidad * dv.PrecioUnitario) AS MontoTotalVendido,
    SUM(dv.Cantidad) AS CantidadUnidadesVendidas
FROM Producto pr
JOIN DetalleVenta dv ON pr.ProductoID = dv.ProductoID
JOIN Venta v ON v.VentaID = dv.VentaID
GROUP BY pr.Tipo, pr.Nombre
HAVING SUM(dv.Cantidad * dv.PrecioUnitario) > 5000
ORDER BY 
    pr.Tipo ASC,
    MontoTotalVendido DESC;

--QUERY 3
--Mostrar los datos de los Pacientes y de las Especialidades con mayor número de pacientes únicos. 
SELECT MAX(CantPacientesUnicos) AS MaxPacientes
FROM (
    SELECT 
        pr.Especialidad,
        COUNT(DISTINCT t.PacienteID) AS CantPacientesUnicos
    FROM Turno t
    JOIN Profesional pr ON pr.ProfesionalID = t.ProfesionalID
    GROUP BY pr.Especialidad
     ) AS PacientesPorEspecialidad;
SELECT P.*
FROM Turno t2
JOIN Profesional pr2 ON pr2.ProfesionalID = t2.ProfesionalID
JOIN Paciente p ON p.PacienteID = t2.PacienteID
JOIN PacientesPorEspecialidad pe ON pe.Especialidad = pr2.Especialidad
JOIN MaxPacientes mp ON pe.CantPacientesUnicos = mp.MaxCantidad
ORDER BY pr2.Especialidad, p.Nombre;

-- QUERY 3
-- Mostrar los datos de los Pacientes y de las Especialidades con mayor número de pacientes únicos

SELECT 
    p.*,
    pr2.Especialidad
FROM Turno t2
JOIN Profesional pr2 ON pr2.ProfesionalID = t2.ProfesionalID
JOIN Paciente p ON p.PacienteID = t2.PacienteID
WHERE pr2.Especialidad IN (
    -- Subconsulta: devuelve las especialidades con el máximo número de pacientes únicos
    SELECT pr.Especialidad
    FROM Turno t
    JOIN Profesional pr ON pr.ProfesionalID = t.ProfesionalID
    GROUP BY pr.Especialidad
    HAVING COUNT(DISTINCT t.PacienteID) = (
        SELECT MAX(CantPacientesUnicos)
        FROM (
            SELECT 
                pr2.Especialidad,
                COUNT(DISTINCT t3.PacienteID) AS CantPacientesUnicos
            FROM Turno t3
            JOIN Profesional pr2 ON pr2.ProfesionalID = t3.ProfesionalID
            GROUP BY pr2.Especialidad
        ) AS Sub
    )
)
ORDER BY pr2.Especialidad, p.Nombre;



--QUERY 4
SELECT
    p.PacienteID,
    p.Nombre,
    p.FechaNacimiento,
    p.Genero,
    p.ObraSocial,
    p.Email,
    p.Telefono,
    SUM(dv.Cantidad) AS TotalProductosComprados
FROM Paciente p
JOIN Venta v ON v.PacienteID = p.PacienteID
JOIN DetalleVenta dv ON dv.VentaID = v.VentaID

WHERE YEAR(v.FechaVenta) = 2024
GROUP BY
    p.PacienteID, p.Nombre, p.FechaNacimiento, p.Genero, p.ObraSocial, p.Email, p.Telefono

HAVING SUM(dv.Cantidad) > (

    SELECT AVG(TotalProductos)
    FROM (
        SELECT
            CAST(SUM(dv2.Cantidad) AS DECIMAL(10, 2)) AS TotalProductos 
        FROM Venta v2
        JOIN DetalleVenta dv2 ON dv2.VentaID = v2.VentaID
        WHERE YEAR(v2.FechaVenta) = 2024
        GROUP BY v2.PacienteID
    ) AS Promedios
   
);










--QUERY 5
SELECT *
FROM Profesional pr
WHERE pr.Honorarios > (
    
    SELECT AVG(Honorarios)
    FROM Profesional
    WHERE Especialidad = pr.Especialidad
)
AND pr.Activo = 1;


--QUERY 6
SELECT 
    t.TurnoID,
    t.FechaHora,
    p.PacienteID,
    p.Nombre AS NombrePaciente,
    pr.ProfesionalID,
    pr.Nombre AS NombreProfesional,
    c.ConsultaID,
    c.Diagnostico,
    c.Recomendaciones,
    c.Fecha AS FechaConsulta
FROM Turno t
JOIN Paciente p ON t.PacienteID = p.PacienteID
JOIN Profesional pr ON t.ProfesionalID = pr.ProfesionalID
JOIN Consulta c ON t.TurnoID = c.TurnoID
WHERE 
    c.Fecha = (
        SELECT MAX(Fecha)
        FROM Consulta
        WHERE TurnoID = t.TurnoID
    )
    AND (
        c.Diagnostico LIKE '%estres%' OR
        c.Diagnostico LIKE '%stress%' OR
        c.Diagnostico LIKE '%ansiedad%' OR
        c.Diagnostico LIKE '%angustia%'
    );



	--PROCEDIMIENTO

	CREATE PROCEDURE SP_Registro_Ventas_Devoluciones
    @ID_PRODUCTO INT,
    @CANT_UNIDADES INT,
    @OPERACION VARCHAR(10), -- 'VENTA' o 'DEVOLUCION'
    @STOCK_FINAL INT OUTPUT,
    @MENSAJE NVARCHAR(200) OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @STOCK_ACTUAL INT;

    -- Verifica si el producto existe
    SELECT @STOCK_ACTUAL = Stock 
    FROM Producto 
    WHERE ProductoID = @ID_PRODUCTO;

    IF @STOCK_ACTUAL IS NULL
    BEGIN
        SET @MENSAJE = 'Error: El producto con ese ID no existe.';
        RETURN;
    END;

    --Valida tipo de operación
    IF UPPER(@OPERACION) NOT IN ('VENTA', 'DEVOLUCION')
    BEGIN
        SET @MENSAJE = 'Error: La operación debe ser "VENTA" o "DEVOLUCION".';
        RETURN;
    END;

    --Operación de venta
    IF UPPER(@OPERACION) = 'VENTA'
    BEGIN
        IF @STOCK_ACTUAL < @CANT_UNIDADES
        BEGIN
            SET @MENSAJE = 'Operación cancelada: no hay stock suficiente.';
            RETURN;
        END;

        UPDATE Producto
        SET Stock = Stock - @CANT_UNIDADES
        WHERE ProductoID = @ID_PRODUCTO;
    END;

    --Operación de devolución
    IF UPPER(@OPERACION) = 'DEVOLUCION'
    BEGIN
        UPDATE Producto
        SET Stock = Stock + @CANT_UNIDADES
        WHERE ProductoID = @ID_PRODUCTO;
    END;

    --Obtener el nuevo stock
    SELECT @STOCK_FINAL = Stock
    FROM Producto
    WHERE ProductoID = @ID_PRODUCTO;

    -- Mensaje final
    IF @STOCK_FINAL = 0
        SET @MENSAJE = 'Operación realizada correctamente. El stock ha quedado en CERO.';
    ELSE
        SET @MENSAJE = 'Operación realizada correctamente.';

END;
GO


DECLARE @STOCK_FINAL INT, @MENSAJE NVARCHAR(200);

-- Ejemplo de venta
EXEC SP_Registro_Ventas_Devoluciones 
     @ID_PRODUCTO = 3, 
     @CANT_UNIDADES = 100, 
     @OPERACION = 'VENTA',
     @STOCK_FINAL = @STOCK_FINAL OUTPUT,
     @MENSAJE = @MENSAJE OUTPUT;

SELECT @STOCK_FINAL AS StockFinal, @MENSAJE AS Mensaje;