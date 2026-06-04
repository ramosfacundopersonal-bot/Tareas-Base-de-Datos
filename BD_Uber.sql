CREATE TABLE Conductores (
    ID_Con INT AUTO_INCREMENT NOT NULL PRIMARY KEY,
    Nombre_y_Apellido VARCHAR(100) NOT NULL,
    DNI VARCHAR(20) NOT NULL,
    N_de_Licencia VARCHAR(50) NOT NULL,
    Telefono VARCHAR(20)
);

CREATE TABLE Vehiculos (
    ID_Veh INT AUTO_INCREMENT NOT NULL PRIMARY KEY,
    Marca_Modelo VARCHAR(100) NOT NULL,
    Patente VARCHAR(15) NOT NULL,
    Año YEAR,
    Color VARCHAR(50),
    ID_Con INT,
    FOREIGN KEY FKID_ConVeh (ID_Con) REFERENCES Conductores(ID_Con)
);

CREATE TABLE Pasajeros (
    ID_Pas INT AUTO_INCREMENT NOT NULL PRIMARY KEY,
    Nombre_y_Apellido VARCHAR(100) NOT NULL,
    DNI VARCHAR(20) NOT NULL,
    Telefono VARCHAR(20),
    Correo_Electronico VARCHAR(100)
);

CREATE TABLE Reservas (
    ID_Res INT AUTO_INCREMENT NOT NULL PRIMARY KEY,
    Fecha DATE NOT NULL,
    Hora TIME NOT NULL,
    Dir_de_Origen VARCHAR(255) NOT NULL,
    Dir_de_Destino VARCHAR(255) NOT NULL,
    Distancia_Estimada DECIMAL(6,2),
    Precio_del_Viaje DECIMAL(10,2) NOT NULL,
    Estado_del_Viaje VARCHAR(50) DEFAULT 'Pendiente',
    ID_Pas INT NOT NULL,
    ID_Con INT,
    ID_Veh INT,
    FOREIGN KEY FKID_PasRes (ID_Pas) REFERENCES Pasajeros(ID_Pas),
    FOREIGN KEY FKID_ConRes (ID_Con) REFERENCES Conductores(ID_Con),
    FOREIGN KEY FKID_VehRes (ID_Veh) REFERENCES Vehiculos(ID_Veh)
);

CREATE TABLE Pagos (
    ID_Pago INT AUTO_INCREMENT NOT NULL PRIMARY KEY,
    Metodo_de_Pago VARCHAR(50) NOT NULL,
    Fecha_de_Pago DATETIME NOT NULL,
    Monto DECIMAL(10,2) NOT NULL,
    ID_Res INT NOT NULL,
    FOREIGN KEY FKID_ResPag (ID_Res) REFERENCES Reservas(ID_Res)
);

INSERT INTO Conductores (Nombre_y_Apellido, DNI, N_de_Licencia, Telefono) VALUES
('Juan Pérez', '12345678', 'LIC-9988', '1122334455'),
('María García', '87654321', 'LIC-1122', '1166778899');

INSERT INTO Vehiculos (Marca_Modelo, Patente, Año, Color, ID_Con) VALUES
('Toyota Corolla', 'ABC-123', 2022, 'Blanco', 1),
('Fiat Cronos', 'XYZ-789', 2021, 'Negro', 2);

INSERT INTO Pasajeros (Nombre_y_Apellido, DNI, Telefono, Correo_Electronico) VALUES
('Carlos López', '20334455', '1155443322', 'carlos@email.com'),
('Ana Martínez', '30998877', '1100998877', 'ana@email.com');

INSERT INTO Reservas (Fecha, Hora, Dir_de_Origen, Dir_de_Destino, Distancia_Estimada, Precio_del_Viaje, Estado_del_Viaje, ID_Pas, ID_Con, ID_Veh) VALUES
('2024-05-20', '14:30:00', 'Av. Rivadavia 1200', 'Calle Falsa 123', 5.5, 2500.00, 'Completado', 1, 1, 1),
('2024-05-21', '09:00:00', 'Terminal Retiro', 'Aeropuerto Ezeiza', 32.2, 15000.00, 'Pendiente', 2, 2, 2);

INSERT INTO Pagos (Metodo_de_Pago, Fecha_de_Pago, Monto, ID_Res) VALUES
('Efectivo', '2024-05-20 15:00:00', 2500.00, 1);

SELECT * FROM Conductores;

SELECT * FROM Vehiculos;

SELECT * FROM Pasajeros;

SELECT * FROM Reservas;

SELECT * FROM Pagos;

SELECT c.Nombre_y_Apellido, v.Marca_Modelo, v.Patente
FROM Conductores c
JOIN Vehiculos v ON c.ID_Con = v.ID_Con;

SELECT 
    r.ID_Res, 
    p.Nombre_y_Apellido AS Pasajero, 
    c.Nombre_y_Apellido AS Chofer, 
    r.Dir_de_Origen, 
    r.Dir_de_Destino, 
    r.Precio_del_Viaje
FROM Reservas r
JOIN Pasajeros p ON r.ID_Pas = p.ID_Pas
JOIN Conductores c ON r.ID_Con = c.ID_Con;

SELECT pa.ID_Pago, pa.Monto, pa.Metodo_de_Pago, re.Dir_de_Destino
FROM Pagos pa
JOIN Reservas re ON pa.ID_Res = re.ID_Res;