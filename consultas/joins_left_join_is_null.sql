
-- Ticket: "Hola, soy del área comercial. Queremos mandarle 
-- un cupón de bienvenida a los clientes que se registraron 
-- pero nunca cargaron combustible. ¿Me pasás la lista con 
-- nombre y ciudad?"

USE SoportePractica;

-- lo primero que pensé fue hacer el JOIN, 
-- con un count para los id de cargas

SELECT cl.nombre, cl.ciudad, COUNT(ca.id) AS cargas_realizadas
FROM clientes cl 
LEFT JOIN cargas ca ON cl.id = ca.cliente_id -- sí o sí LEFT JOIN, porque necesito los clientes que NO tienen cargas
GROUP BY cl.nombre, cl.ciudad, cl.id
HAVING COUNT(ca.id) = 0; 

-- HAVING siempre va después del GROUP BY, a diferencia de WHERE que va antes.

-- había una forma más sencilla de hacerlo:

SELECT cl.nombre, cl.ciudad, ca.id AS cargas_realizadas
FROM clientes cl  
LEFT JOIN cargas ca ON cl.id = ca.cliente_id
WHERE ca.id IS NULL;

--

-- Ticket: "Hola, soy de mantenimiento. Queremos saber si hay 
-- surtidores que nunca registraron una carga: puede que estén 
-- rotos o mal configurados. ¿Me pasás cuáles son, con el nombre 
-- de la estación y la ciudad, así mandamos a alguien?"

-- necesito un join entre surtidores y cargas, y filtrar por
-- aquellos surtidores donde cargas esté nulo. Para poder mostrarle
-- los datos de la estación necesito otro JOIN con estaciones.

SELECT s.nombre AS surtidor, e.nombre AS estacion, e.ciudad, c.id AS cargas_realizadas
FROM surtidores s
LEFT JOIN cargas c ON c.surtidor_id = s.id -- de nuevo, ojo acá, tiene que ser LEFT JOIN, porque buscamos sin coincidencias
JOIN estaciones e ON s.estacion_id = e.id
WHERE c.id IS NULL;