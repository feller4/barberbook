-- Base de datos de BarberBook (versión 1)

CREATE DATABASE barberbook;
USE barberbook;

-- Usuarios de la web (clientes, barberos y administrador)
CREATE TABLE usuarios (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  rol VARCHAR(20) NOT NULL DEFAULT 'cliente'
);

-- Barberos de la barbería
CREATE TABLE barberos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  usuario_id INT NOT NULL,
  nombre VARCHAR(100) NOT NULL,
  FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);

-- Servicios que ofrece la barbería
CREATE TABLE servicios (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  duracion_min INT NOT NULL,
  precio DECIMAL(6,2) NOT NULL
);

-- Horario de trabajo de cada barbero
CREATE TABLE horarios (
  id INT AUTO_INCREMENT PRIMARY KEY,
  barbero_id INT NOT NULL,
  dia_semana INT NOT NULL,
  hora_inicio TIME NOT NULL,
  hora_fin TIME NOT NULL,
  FOREIGN KEY (barbero_id) REFERENCES barberos(id)
);

-- Citas reservadas
CREATE TABLE citas (
  id INT AUTO_INCREMENT PRIMARY KEY,
  cliente_id INT NOT NULL,
  barbero_id INT NOT NULL,
  servicio_id INT NOT NULL,
  fecha DATE NOT NULL,
  hora_inicio TIME NOT NULL,
  hora_fin TIME NOT NULL,
  estado VARCHAR(20) NOT NULL DEFAULT 'activa',
  FOREIGN KEY (cliente_id) REFERENCES usuarios(id),
  FOREIGN KEY (barbero_id) REFERENCES barberos(id),
  FOREIGN KEY (servicio_id) REFERENCES servicios(id)
);

-- Datos de prueba (en Laravel las contraseñas se guardan cifradas, aquí son solo de ejemplo)
INSERT INTO usuarios (nombre, email, password, rol) VALUES
('Admin', 'admin@barberbook.es', '1234', 'admin'),
('Carlos Ruiz', 'carlos@barberbook.es', '1234', 'barbero'),
('Laura Gómez', 'laura@correo.es', '1234', 'cliente');

INSERT INTO barberos (usuario_id, nombre) VALUES (2, 'Carlos');

INSERT INTO servicios (nombre, duracion_min, precio) VALUES
('Corte clásico', 30, 12.00),
('Corte y barba', 45, 18.00),
('Arreglo de barba', 20, 8.00),
('Degradado', 40, 15.00);

INSERT INTO horarios (barbero_id, dia_semana, hora_inicio, hora_fin) VALUES
(1, 1, '10:00', '14:00'),
(1, 1, '17:00', '21:00');
