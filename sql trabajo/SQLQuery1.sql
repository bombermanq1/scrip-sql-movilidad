/*
   Estudio de movilidad
   Sector: Comuna 3 - Manrique, Carrera 45, Medellin
    */
  


CREATE DATABASE BD_MovilidadManrique;
GO

USE BD_MovilidadManrique;

CREATE TABLE investigadores (
    id_investigador INT IDENTITY(1,1) PRIMARY KEY,
    nombre_completo VARCHAR(120) NOT NULL,
    correo          VARCHAR(130) NOT NULL,
    rol             VARCHAR(40)  NOT NULL
);

CREATE TABLE zonas (
    id_zona     INT IDENTITY(1,1) PRIMARY KEY,
    nombre_zona VARCHAR(100) NOT NULL,
    barrio      VARCHAR(80)  NOT NULL,
    comuna      VARCHAR(80)  NOT NULL
);

CREATE TABLE observaciones (
    id_observacion  INT IDENTITY(1,1) PRIMARY KEY,
    id_investigador INT NOT NULL,
    id_zona         INT NOT NULL,
    problema        VARCHAR(150) NOT NULL,
    descripcion     VARCHAR(400) NOT NULL,
    nivel_gravedad  VARCHAR(10)  NOT NULL,
    fecha           DATE NOT NULL,
    FOREIGN KEY (id_investigador) REFERENCES investigadores(id_investigador),
    FOREIGN KEY (id_zona) REFERENCES zonas(id_zona)
);

CREATE TABLE recomendaciones (
    id_recomendacion INT IDENTITY(1,1) PRIMARY KEY,
    id_observacion   INT NOT NULL,
    recomendacion    VARCHAR(300) NOT NULL,
    responsable      VARCHAR(150) NOT NULL,
    FOREIGN KEY (id_observacion) REFERENCES observaciones(id_observacion)
);

CREATE TABLE seguimiento (
    id_seguimiento   INT IDENTITY(1,1) PRIMARY KEY,
    id_recomendacion INT NOT NULL,
    estado           VARCHAR(20) NOT NULL,
    fecha_revision   DATE NOT NULL,
    comentario       VARCHAR(300) NULL,
    FOREIGN KEY (id_recomendacion) REFERENCES recomendaciones(id_recomendacion)
);


INSERT INTO investigadores (nombre_completo, correo, rol) VALUES
('Matthew Cano Uribe',    'matthew.cano@correo.itm.edu.co', 'Investigador principal'),
('Sofia Ramirez Gomez',   'sofia.ramirez@correo.itm.edu.co', 'Auxiliar de campo'),
('Carlos Mejia Lopez',    'carlos.mejia@correo.itm.edu.co',  'Auxiliar de campo'),
('Laura Gomez Restrepo',  'laura.gomez@correo.itm.edu.co',   'Analista de datos'),
('Andres Perez Molina',   'andres.perez@itm.edu.co',         'Docente asesor');

INSERT INTO zonas (nombre_zona, barrio, comuna) VALUES
('Corredor vial Carrera 45',         'Manrique Central', 'Comuna 3 - Manrique'),
('Entorno educativo Santa Ines',     'Santa Ines',        'Comuna 3 - Manrique'),
('Sector Las Granjas',               'Las Granjas',       'Comuna 3 - Manrique'),
('Sector El Pomar',                  'El Pomar',          'Comuna 3 - Manrique'),
('Conexion Campo Valdes - Manrique', 'Campo Valdes',      'Comuna 4 - Aranjuez');

INSERT INTO observaciones (id_investigador, id_zona, problema, descripcion, nivel_gravedad, fecha) VALUES
(1, 1, 'Deterioro del anden',
 'El anden tiene huecos y desniveles que dificultan caminar.','Alta', '2026-06-01'),
(2, 3, 'Rampa bloqueada',
 'La rampa para movilidad reducida esta ocupada por motos.','Media', '2026-06-03'),
(3, 4, 'Escombros en el anden',
 'Hay materiales de construccion sobre el anden y la gente camina por la calle.','Alta', '2026-06-05'),
(1, 2, 'Cruce peatonal sin senales',
 'No hay cebra ni senales, es confuso para peatones y carros.','Alta', '2026-06-08'),
(4, 1, 'Poca iluminacion',
 'De noche el sector queda muy oscuro y se siente inseguro.','Media', '2026-06-10'),
(2, 3, 'Anden levantado por raices',
 'Las raices de los arboles levantaron las baldosas del anden.','Media', '2026-06-12'),
(3, 5, 'Cruce con poca visibilidad','Es dificil ver los carros que vienen al cruzar.','Alta', '2026-06-14');
INSERT INTO recomendaciones (id_observacion, recomendacion, responsable) VALUES
(1, 'Reparar y nivelar el anden.',                              'Secretaria de Infraestructura Fisica'),
(2, 'Controlar el parqueo indebido en la rampa.',                'Secretaria de Movilidad'),
(3, 'Retirar los escombros del espacio publico.',                'Inspeccion urbana'),
(4, 'Pintar la cebra y poner senales verticales.',                'Secretaria de Movilidad'),
(5, 'Revisar y agregar luminarias.',                              'Empresas Publicas de Medellin'),
(6, 'Reparar el anden y cuidar el arbolado.',                     'Secretaria de Medio Ambiente');
INSERT INTO seguimiento (id_recomendacion, estado, fecha_revision, comentario) VALUES
(1, 'En proceso', '2026-06-20', 'La secretaria ya visito la zona.'),
(2, 'Pendiente',  '2026-06-20', 'Aun no se ha hecho control en el sector.'),
(3, 'Completado', '2026-06-22', 'Los escombros fueron retirados.'),
(4, 'Pendiente',  '2026-06-22', 'Se espera programacion de la senalizacion.'),
(5, 'En proceso', '2026-06-25', 'Se realizo diagnostico de las luminarias.');

SELECT
    o.id_observacion,o.problema,
    i.nombre_completo AS investigador,
    z.nombre_zona,
    z.barrio,o.nivel_gravedad, o.fecha
FROM observaciones o
INNER JOIN investigadores i ON o.id_investigador = i.id_investigador
INNER JOIN zonas z          ON o.id_zona = z.id_zona
ORDER BY o.fecha DESC;

SELECT
    i.nombre_completo AS investigador,
    COUNT(o.id_observacion) AS total_observaciones
FROM investigadores i
INNER JOIN observaciones o ON i.id_investigador = o.id_investigador
GROUP BY i.nombre_completo
ORDER BY total_observaciones DESC;

SELECT
    o.problema,z.barrio,o.nivel_gravedad,r.recomendacion,r.responsable
FROM observaciones o
INNER JOIN zonas z            ON o.id_zona = z.id_zona
INNER JOIN recomendaciones r  ON o.id_observacion = r.id_observacion;

SELECT
    o.problema,
    r.recomendacion,
    r.responsable,
    s.estado,
    s.fecha_revision,
    s.comentario
FROM recomendaciones r
INNER JOIN observaciones o ON r.id_observacion = o.id_observacion
INNER JOIN seguimiento s   ON r.id_recomendacion = s.id_recomendacion;
