

-- Ticket: "Hola, soy de marketing. Vamos a lanzar un
-- programa de fidelidad, pero solo en las ciudades donde 
-- nuestros clientes registrados cargan seguido. 
-- ¿Me pasás las ciudades de los clientes que suman más de 
-- 10 cargas, con la cantidad de cada una, de mayor a menor?"

-- me está pidiendo que le muestre ciudades de clientes, o
-- sea que tengo que empezar por mirar clientes, y
-- mostrar ciudades. Tengo que filtrar solo por clientes con
-- más de 10 cargas, mostrar cantidad de cargas, y ordenarlas
-- de forma descendente.

USE SoportePractica;

SELECT cl.id, cl.ciudad, COUNT(ca.id) AS cargas_realizadas
FROM clientes cl
JOIN cargas ca ON cl.id = ca.cliente_id -- INNER JOIN descarta cargas sin cliente identificado
GROUP BY cl.id, cl.ciudad -- todo lo que va en el SELECT tiene que estar en el GROUP BY
HAVING COUNT(ca.id) > 10
ORDER BY cargas_realizadas DESC;

-- "No es lo que te pedí. Queremos saber en qué ciudades se carga 
-- más. Sumá todas las cargas de los clientes de cada ciudad, y 
-- pasame solo las ciudades que tengan más de 10 cargas en total, 
-- de mayor a menor."

-- okey, interpreté mal, lo que quería era una lista de ciudades, cada 
-- ciudad debe decir la cantidad de cargas de clientes con id. 

SELECT cl.ciudad, COUNT(ca.id) AS cargas_ciudad
FROM clientes cl
JOIN cargas ca ON cl.id = ca.cliente_id
GROUP BY cl.ciudad
HAVING COUNT(ca.id) > 10
ORDER BY cargas_ciudad DESC;