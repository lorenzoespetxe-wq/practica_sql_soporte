
-- "Hola, soy de atención al cliente. Tengo una 
-- clienta de Córdoba en línea y anoté el nombre 
-- rápido: maria elena romero. ¿Me confirmás si está
-- registrada?"

USE SoportePractica

SELECT * FROM clientes 
WHERE nombre LIKE '%lena _omero' 
AND ciudad = 'Córdoba';

-- SQL Server me lo devolvió aunque está como MARÍA ELENA ROMERO,
-- eso es porque está configurado como Modern_Spanish_CI_AS
-- CI = case insensitive, AS = accent sensitive

-- por un ejercicio anterior ya sé que Córdoba está
-- guardado con la cadena exacta.

-- sin embargo hay una manera de no tener que estar 
-- calculando qué cadena poner:

SELECT * FROM clientes 
WHERE nombre = 'maria elena romero'
COLLATE Modern_Spanish_CI_AI
AND ciudad = 'cordoba' 
COLLATE Modern_Spanish_CI_AI;