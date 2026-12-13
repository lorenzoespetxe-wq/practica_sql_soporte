

-- "Hola, soy de facturación. Nos llegaron reclamos de 
-- cobros dobles. Necesito detectar en toda la base las 
-- cargas que se registraron más de una vez: mismo cliente, 
-- mismo surtidor, mismo combustible y mismos litros, 
-- el mismo día."

-- este tipo de consulta nunca me lo había planteado, 
-- se resuelve con un GROUP BY que abarca los campos
-- que me indican que van a estar duplicados, en vez de un
-- GROUP BY como el que solemos hacer que agrupa por
-- un solo campo.

USE SoportePractica;

SELECT cliente_id, surtidor_id, combustible_id, litros, CAST(fecha AS DATE),
COUNT(*) AS veces
FROM cargas
GROUP BY cliente_id, surtidor_id, combustible_id, litros, CAST(fecha AS DATE)
HAVING COUNT(*) > 1;

-- GROUP BY arma un grupo por cada combinación de los campos repetidos; en 
-- SELECT pedimos lo mismo que en GROUP BY, pero le agregamos el COUNT(*),
-- para que nos diga cuántas veces aparece esa combinación; en HAVING pedimos
-- solo COUNT > 1, entonces solo nos traerá los repetidos; CAST como DATE porque
-- los duplicados tendrán una pequeña diferencia en el momento de carga seguramente.

-- si necesitamos los nombres en vez de IDs tenemos que sumarles los JOIN

SELECT cl.nombre, s.nombre AS surtidor, co.nombre AS combustible, litros,
CAST(ca.fecha AS DATE) AS dia, COUNT(*) AS veces FROM cargas ca
JOIN combustibles co ON ca.combustible_id = co.id
JOIN clientes cl ON ca.cliente_id = cl.id
JOIN surtidores s ON ca.surtidor_id = s.id
GROUP BY cl.id, cl.nombre, s.nombre, co.nombre, litros, CAST(ca.fecha AS DATE)
HAVING COUNT(*) > 1;

-- en el GROUP BY mantenemos el cl.id aunque no lo mostremos
-- podemos agregarle una pequeña sección al SELECT para poder visualizar los 
-- id de las cargas a eliminar:

SELECT cl.nombre, s.nombre AS surtidor, co.nombre AS combustible, litros,
CAST(ca.fecha AS DATE) AS dia, COUNT(*) AS veces,
MIN(ca.id) AS original, MAX(ca.id) AS repetida -- dentro del group by, buscan el id más chico y más grande
FROM cargas ca
JOIN combustibles co ON ca.combustible_id = co.id
JOIN clientes cl ON ca.cliente_id = cl.id
JOIN surtidores s ON ca.surtidor_id = s.id
GROUP BY cl.id, cl.nombre, s.nombre, co.nombre, litros, CAST(ca.fecha AS DATE)
HAVING COUNT(*) > 1;

-- vamos a borrar los duplicados:

BEGIN TRAN;
SELECT @@TRANCOUNT;

DELETE FROM cargas
WHERE id IN (112, 71, 139); -- usamos IN para multiples DELETE

ROLLBACK;