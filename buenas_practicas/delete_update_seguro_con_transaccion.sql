--   Consigna: el cliente 13 tiene una carga duplicada en el surtidor
-- 4 (dos filas iguales, con un minuto de diferencia). Escribí un 
-- script que borre solo la más nueva de las dos, de forma segura.

USE SoportePractica;

-- filtramos por los datos que nos dio para verificar

SELECT * FROM cargas 
WHERE cliente_id = 13 AND surtidor_id = 4;

-- efectivamente las cargas 111 y 112 son las mismas

BEGIN TRAN; -- transacción segura

DELETE FROM cargas 
WHERE id = 112; -- tiene que salir una sola fila afectada

SELECT * FROM cargas 
WHERE cliente_id = 13 AND surtidor_id = 4; -- tiene que devolver 2 en vez de 3

ROLLBACK TRAN; -- porque luego necesitaremos ese duplicado, si no sería COMMIT

-- Un poco más realista...

-- Ticket: "Hola, soy Gabriel Fernández, de Córdoba. Anoche cargué 
-- Súper en la estación del centro, eran como las nueve y media o 
-- diez menos cuarto, pagué 36 mil pesos. En la app no me aparece 
-- la carga y no me sumó los puntos."

-- primero voy a ubicar a Gabriel de Córdoba, así ya me manejo con su ID

-- para esta primera consulta evité todos los acentos y mayúsculas
-- si me familiarizo más con los datos tal vez no sea necesario
SELECT * FROM clientes
WHERE nombre LIKE '_abriel _ern_ndez' AND ciudad LIKE '%rdoba';

-- el cliente tiene el id 3, y la ciudad está guardada como Córdoba

SELECT * FROM estaciones
WHERE nombre LIKE '%entro%' AND ciudad = 'Córdoba';

-- la estación centro de córdoba tiene el id 1

SELECT TOP 10 c.cliente_id, s.estacion_id, c.fecha, c.total, comb.nombre  FROM cargas c
JOIN surtidores s ON c.surtidor_id = s.id
JOIN combustibles comb ON c.combustible_id = comb.id
WHERE c.cliente_id = 3 AND s.estacion_id = 1
ORDER BY fecha DESC;

-- hoy es 12, y no tenemos ninguna carga el 11, el más reciente es 
-- el 10, pero es de gasoil, no coincide con lo que me consulta el cliente.

-- ahora tengo primero que nada preguntarle si pagó en efectivo o con la 
-- app, porque si pagó en efectivo entonces puede que no se haya identificado
-- y por eso no le sumaron los puntos, de hecho voy a revisar si hay una 
-- carga con cliente_id = NULL de esos datos

SELECT TOP 10 c.id, c.cliente_id, s.estacion_id, c.fecha, c.total, comb.nombre  FROM cargas c
JOIN surtidores s ON c.surtidor_id = s.id
JOIN combustibles comb ON c.combustible_id = comb.id
WHERE c.cliente_id IS NULL AND s.estacion_id = 1 AND comb.nombre = 'Súper'
ORDER BY fecha DESC;

-- encontramos la carga, lo esperable es que el cliente me diga que sí, 
-- que pagó en efectivo y se olvidó de identificarse. Si me dice que pagó
-- con la app tengo que comunicar la situación para que se revise su
-- correcto funcionamiento.

BEGIN TRAN;

UPDATE cargas
SET cliente_id = 3
WHERE id = 233; -- 1 row affected tiene que decir

SELECT * FROM cargas WHERE id = 233; -- verificamos

ROLLBACK TRAN; -- COMMIT en un entorno != testing

-- ahora debería aparecerle en su app, confirmo que sea así con el cliente
-- sin embargo el tema de los puntos probablemente se maneje en 
-- el backend cuando se hace la compra, así que no lo verá reflejado
-- debe evaluarse aparte.