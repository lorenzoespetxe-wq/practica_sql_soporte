
-- Ticket: "Hola, soy el supervisor de la red. Un encargado me 
-- dice que ayer se registraron menos cargas que lo normal. 
-- ¿Me pasás cuántas cargas hubo por día en toda la red en la 
-- última semana, ordenado del día más reciente al más viejo?"

-- tengo que hacer un select, count cargas.id, group by fecha, where
-- fecha últimos 7 días, order by fecha desc
-- tengo que castear fecha como date
-- lo que me están pidiendo son los últimos 7 días exactos
-- no tengo que traerle contenido de hoy

USE SoportePractica;

-- cuando filtramos días completos, hay que convertir todo a DATE
-- incluyendo las "fechas límite" (dateadd(day, -7, cast(...)...))

-- ¿por qué? porque si comparo el día casteado, SQL Server lo lee
-- como 12/12 (a las 00:00 am), en cambio si no casteo, es 
-- 12/12 a las 15:30 pm (por ejemplo) y por ende incluso cargas del 
-- día de hoy parecen anteriores, porque lo casteamos y se volvieron
-- a las 00:00.

-- ¡se castea todo!

SELECT  CAST(fecha AS DATE) AS dia, COUNT(id) AS cargas_del_dia
FROM cargas c
WHERE CAST(fecha AS DATE) >= DATEADD(DAY, -7, CAST(GETDATE() AS DATE)) 
AND CAST(fecha AS DATE) < CAST(GETDATE() AS DATE) 
GROUP BY CAST(fecha AS DATE)
ORDER BY dia DESC;

--

-- Ticket: "Hola, soy del área de compras. 
-- Necesito dos datos para reponer stock:
-- ¿Cuántos litros de cada combustible se vendieron ayer en total?
-- ¿Y cuántas cargas hubo en total en las últimas 24 horas?"

-- la pregunta 2 es un count filtrando sin castear como fecha,
-- porque me está pidiendo específicamente las últimas 24 hs

SELECT COUNT(id) AS cargas_totales FROM cargas
WHERE fecha >= DATEADD(HOUR, -24, GETDATE());

-- la pregunta 1 sí me pide castear como fecha, ayer != últimas 24 hs
-- y tengo que hacer un join a la tabla combustibles

SELECT co.nombre, SUM(ca.litros) AS litros_vendidos FROM cargas ca
JOIN combustibles co ON ca.combustible_id = co.id
WHERE CAST(ca.fecha AS DATE) = DATEADD(DAY, -1, CAST(GETDATE() AS DATE))
GROUP BY co.id, co.nombre;

-- "Che, pero no se ve el Gasoil Premium, ¿qué onda?"

-- el filtro de WHERE fecha = ayer, me está sacando completamente el
-- Gasoil Premium porque no se vendió ninguna ayer, y no me lo marca 
-- como 0. Necesito otra solución. Esta es la que encontré con ayuda
-- de un LLM:

SELECT co.nombre, ISNULL(SUM(ca.litros),0) AS litros_vendidos 
FROM combustibles co
LEFT JOIN cargas ca 
	ON co.id = ca.combustible_id
	AND CAST(ca.fecha AS DATE) = DATEADD(DAY, -1, CAST(GETDATE() AS DATE))
-- sacamos el WHERE, pusimos la condición en el JOIN arriba
GROUP BY co.id, co.nombre;

-- también con ISNULL(SUM(...),0) hacemos que si es nulo devuelva 0

-- con LEFT JOIN, un filtro en la tabla derecha tiene que ir en el 
-- ON, así decide qué se pega sin borrar las filas de la izquierda.