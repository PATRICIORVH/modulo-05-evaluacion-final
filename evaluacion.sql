-- =====================================================
-- EVALUACIÓN FINAL MÓDULO 5
-- Base de datos: modulo_05_evaluacion
-- Script ejecutado en PostgreSQL (pgAdmin 4)
-- =====================================================

-- =====================================================
-- LIMPIEZA
-- =====================================================
DROP TABLE IF EXISTS reparto_soltera_otra_vez;
DROP TABLE IF EXISTS reparto_papi_ricky;


-- =========================================
-- TABLA: reparto_soltera_otra_vez
-- =========================================
CREATE TABLE reparto_soltera_otra_vez (
    nombre VARCHAR(255) PRIMARY KEY,
    temporadas INT,
    protagonico BOOLEAN,
    sueldo INT
);

INSERT INTO reparto_soltera_otra_vez VALUES
('Paz Bascuñán', 3, true, 100),
('Pablo Macaya', 3, true, 100),
('Cristián Arriagada', 3, true, 95),
('Josefina Montané', 2, true, 90),
('Loreto Aravena', 3, true, 95),
('Lorena Bosch', 2, true, 90),
('Nicolás Poblete', 2, true, 85),
('Héctor Morales', 3, true, 80),
('Aranzazú Yankovic', 2, true, 80),
('Luis Gnecco', 3, true, 95),
('Catalina Guerra', 3, true, 90),
('Solange Lackington', 2, true, 70),
('Ignacio Garmendia', 2, true, 70),
('Julio González', 3, true, 75),
('Antonella Orsini', 3, true, 70),
('Tamara Acosta', 1, false, 60),
('Silvia Santelices', 1, false, 55),
('Alejandro Trejo', 1, false, 55),
('Grimanesa Jiménez', 1, false, 60);

-- =========================================
-- TABLA: reparto_papi_ricky
-- =========================================
CREATE TABLE reparto_papi_ricky (
    nombre VARCHAR(255) PRIMARY KEY,
    capitulos INT,
    protagonico BOOLEAN,
    sueldo INT
);

INSERT INTO reparto_papi_ricky VALUES
('Jorge Zabaleta', 135, true, 100),
('Belén Soto', 135, true, 100),
('Tamara Acosta', 135, true, 100),
('María Elena Swett', 135, true, 100),
('Juan Falcón', 135, true, 95),
('Silvia Santelices', 135, true, 85),
('Leonardo Perucci', 135, true, 85),
('Teresita Reyes', 135, true, 80),
('Luis Gnecco', 135, true, 75),
('Alejandro Trejo', 135, true, 65),
('Grimanesa Jiménez', 135, true, 60),
('Remigio Remedy', 135, true, 60),
('Maná Paz Granjen', 135, true, 55),
('Héctor Morales', 135, true, 50),
('César Caillet', 135, true, 40),
('José Tomás Guzmán', 135, true, 25),
('Manuel Aguirre', 135, true, 30);

-- Verificación tablas existentes

SELECT * FROM reparto_soltera_otra_vez;
SELECT * FROM reparto_papi_ricky;


-- =====================================================
-- PARTE 1 - CONSULTA 1
-- Actores que participaron en ambas teleseries
-- =====================================================
SELECT 
    s.nombre,
    s.sueldo AS sueldo_soltera,
    p.sueldo AS sueldo_papi,
    (s.sueldo + p.sueldo) AS sueldo_total
FROM reparto_soltera_otra_vez s
INNER JOIN reparto_papi_ricky p
    ON s.nombre = p.nombre
ORDER BY nombre;


-- =====================================================
-- PARTE 1 - CONSULTA 2
-- Actores que participaron exclusivamente en Soltera otra vez
-- con sueldo mayor a 90
-- =====================================================
SELECT 
    s.nombre,
    s.sueldo
FROM reparto_soltera_otra_vez s
LEFT JOIN reparto_papi_ricky p
    ON s.nombre = p.nombre
WHERE p.nombre IS NULL
  AND s.sueldo > 90
ORDER BY nombre;


-- =====================================================
-- PARTE 1 - CONSULTA 3
-- Actores con sueldo inferior a 85 que actuaron
-- en cualquiera de las dos teleseries, pero no en ambas
-- =====================================================
SELECT nombre, sueldo
FROM (
    SELECT s.nombre, s.sueldo
    FROM reparto_soltera_otra_vez s
    LEFT JOIN reparto_papi_ricky p
        ON s.nombre = p.nombre
    WHERE p.nombre IS NULL

    UNION ALL

    SELECT p.nombre, p.sueldo
    FROM reparto_papi_ricky p
    LEFT JOIN reparto_soltera_otra_vez s
        ON p.nombre = s.nombre
    WHERE s.nombre IS NULL
) exclusivos
WHERE sueldo < 85
ORDER BY nombre;



-- =====================================================
-- PARTE 2 - MODELO ENTIDAD RELACIÓN
-- =====================================================

-- -----------------------------------------------------
-- TABLA: actores
-- -----------------------------------------------------
DROP TABLE IF EXISTS reparto_actores;
DROP TABLE IF EXISTS actores;
DROP TABLE IF EXISTS teleseries;

CREATE TABLE actores (
    id_actor SERIAL PRIMARY KEY,
    nombre VARCHAR(255) UNIQUE NOT NULL
);

-- -----------------------------------------------------
-- TABLA: teleseries
-- -----------------------------------------------------
CREATE TABLE teleseries (
    id_teleserie SERIAL PRIMARY KEY,
    nombre VARCHAR(255) UNIQUE NOT NULL
);

-- -----------------------------------------------------
-- TABLA: reparto_actores
-- -----------------------------------------------------
CREATE TABLE reparto_actores (
    id_reparto SERIAL PRIMARY KEY,
    id_actor INT NOT NULL,
    id_teleserie INT NOT NULL,
    sueldo INT,
    rol VARCHAR(20),
    capitulos INT,
    FOREIGN KEY (id_actor) REFERENCES actores(id_actor),
    FOREIGN KEY (id_teleserie) REFERENCES teleseries(id_teleserie)
);


-- -----------------------------------------------------
-- INSERT: teleseries
-- -----------------------------------------------------
INSERT INTO teleseries (nombre) VALUES
('Soltera otra vez'),
('Papi Ricky');


-- -----------------------------------------------------
-- INSERT: actores (sin duplicados)
-- -----------------------------------------------------
INSERT INTO actores (nombre)
SELECT DISTINCT nombre FROM reparto_soltera_otra_vez
UNION
SELECT DISTINCT nombre FROM reparto_papi_ricky;


-- -----------------------------------------------------
-- INSERT: reparto_actores desde Soltera otra vez
-- -----------------------------------------------------
INSERT INTO reparto_actores (id_actor, id_teleserie, sueldo, rol, capitulos)
SELECT
    a.id_actor,
    t.id_teleserie,
    s.sueldo,
    CASE 
        WHEN s.protagonico = true THEN 'protagonico'
        ELSE 'reparto'
    END AS rol,
    s.temporadas
FROM reparto_soltera_otra_vez s
JOIN actores a ON a.nombre = s.nombre
JOIN teleseries t ON t.nombre = 'Soltera otra vez';


-- -----------------------------------------------------
-- INSERT: reparto_actores desde Papi Ricky
-- -----------------------------------------------------
INSERT INTO reparto_actores (id_actor, id_teleserie, sueldo, rol, capitulos)
SELECT
    a.id_actor,
    t.id_teleserie,
    p.sueldo,
    CASE 
        WHEN p.protagonico = true THEN 'protagonico'
        ELSE 'reparto'
    END AS rol,
    p.capitulos
FROM reparto_papi_ricky p
JOIN actores a ON a.nombre = p.nombre
JOIN teleseries t ON t.nombre = 'Papi Ricky';


-- =====================================================
-- PARTE 2 - CONSULTA FINAL
-- Actores de reparto por teleserie
-- (no incluye protagonistas ni secundarios)
-- =====================================================
SELECT
    t.nombre AS teleserie,
    a.nombre AS actor,
    r.sueldo
FROM reparto_actores r
JOIN actores a ON r.id_actor = a.id_actor
JOIN teleseries t ON r.id_teleserie = t.id_teleserie
WHERE r.rol = 'reparto'
ORDER BY t.nombre, a.nombre;
