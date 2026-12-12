
-- creamos la DB X si no existe
IF DB_ID('SoportePractica') IS NULL
    CREATE DATABASE SoportePractica;

GO 
-- es necesario separar la ejecución para que no se rompa el script
-- si no, cuando "compila" el USE SoportePractica, la base aún no existe

USE SoportePractica; -- seleccionamos la DB, verificamos que es la que queremos

SELECT DB_NAME(); -- traemos el nombre de la DB

-- creamos las tablas "independientes" (sin FK)

CREATE TABLE clientes (
    id INT IDENTITY(1,1) PRIMARY KEY, -- IDENTITY(,) genera el valor en cada insert, el primer 1 es el valor inicial (seed), y 1 es el incremento por insert. PK no se repite no puede ser NULL.
    nombre NVARCHAR(100) NOT NULL,
    ciudad NVARCHAR(100) NOT NULL -- esto no está normalizado, tendría que ser una FK a una tabla ciudad
);

CREATE TABLE estaciones (
    id INT IDENTITY(1,1) PRIMARY KEY, 
    nombre NVARCHAR(100) NOT NULL,
    ciudad NVARCHAR(100) NOT NULL
);

CREATE TABLE combustibles (
    id INT IDENTITY(1,1) PRIMARY KEY, 
    nombre NVARCHAR(30) NOT NULL UNIQUE, -- no queremos que se carguen 2 SUPER por error
    precio_litro DECIMAL(10,2) NOT NULL CHECK (precio_litro > 0)
);

-- creamos tablas "dependientes" (con FK)

CREATE TABLE surtidores (
    id INT IDENTITY(1,1) PRIMARY KEY,
    estacion_id INT REFERENCES estaciones(id) NOT NULL,
    nombre NVARCHAR(100) NOT NULL
);

CREATE TABLE cargas (
    id INT IDENTITY(1,1) PRIMARY KEY,
    surtidor_id INT REFERENCES surtidores(id) NOT NULL,
    cliente_id INT REFERENCES clientes(id) NULL, -- NULL permitido, en caso de que no tengan cuenta con la app / no se identifiquen
    fecha DATETIME2 NOT NULL, -- podemos castearlo como DATE despues si no queremos la hora, pero guardarla en general es mejor
    combustible_id INT NOT NULL REFERENCES combustibles(id), -- es un input diario en la operacion de carga, tiene que tener su tabla para evitar error de carga.
    litros DECIMAL(10,2) NOT NULL,
    precio_litro DECIMAL(10,2) NOT NULL, -- precio al momento de la carga, importante para datos de contabilidad historica, no se actualiza
    total AS CAST(litros * precio_litro AS DECIMAL(12,2)) PERSISTED
);