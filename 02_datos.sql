
USE SoportePractica;

INSERT INTO combustibles (nombre, precio_litro) VALUES
    (N'Súper', 1200),
    (N'Premium', 1400),
    (N'Gasoil', 1100),
    (N'Gasoil Premium', 1300);

-- con mayúsculas, minúsculas, y tildes

INSERT INTO estaciones (nombre, ciudad) VALUES
    (N'Estación Centro', N'Córdoba'),
    (N'Av. Colón y Cañada', N'Córdoba'),
    (N'MERCADO NORTE', N'Córdoba'),
    (N'Ruta 19 Km 7', N'Córdoba'),
    (N'Terminal Norte', N'Rosario'),
    (N'estación del puerto', N'Rosario'),
    (N'Av. Pellegrini 1500', N'Rosario'),
    (N'Costanera Sur', N'Mendoza'),
    (N'ruta 40 norte', N'Mendoza'),
    (N'Parque Patricios', N'Buenos Aires'),
    (N'Av. Rivadavia 8200', N'Buenos Aires'),
    (N'ESTACIÓN LA BOCA', N'Buenos Aires'),
    (N'Diagonal 74 esquina 9', N'La Plata'),
    (N'Ruta 2 Km 404', N'Mar del Plata'),
    (N'puerto de pescadores', N'Mar del Plata'),
    (N'RUTA 51 ACCESO SUR', N'Salta'),
    (N'Av. Independencia 650', N'Tucumán'),
    (N'Ruta 22 Km 1220', N'Neuquén'),
    (N'Bulevar Pellegrini', N'Santa Fe'),
    (N'Av. Alem 350', N'Bahía Blanca');

-- ¡hay homónimos!

INSERT INTO clientes (nombre, ciudad) VALUES
    (N'Rodrigo Sánchez', N'Córdoba'),
    (N'Ana Lucía Pereyra', N'Córdoba'),
    (N'Gabriel Fernández', N'Córdoba'), -- homónimo A
    (N'Julieta Ledesma', N'Córdoba'),
    (N'Ignacio Quiroga', N'Córdoba'),
    (N'MARÍA ELENA ROMERO', N'Córdoba'),
    (N'Sebastián Ávila', N'Córdoba'),
    (N'Florencia Acosta', N'Córdoba'),
    (N'Germán Peralta', N'Córdoba'),
    (N'Rocío Benavídez', N'Córdoba'),
    (N'Tomás Herrera', N'Córdoba'),
    (N'Cecilia Olmos', N'Córdoba'),
    (N'Nicolás Gutiérrez', N'Córdoba'),
    (N'Mariela Díaz', N'Córdoba'),
    (N'Bruno Figueroa', N'Córdoba'),
    (N'Lorena Sosa', N'Córdoba'),
    (N'Laura Benítez', N'Rosario'), -- homónimo B
    (N'Hernán Correa', N'Rosario'),
    (N'Victoria Molina', N'Rosario'),
    (N'Gonzalo Arce', N'Rosario'),
    (N'sofía Ramírez', N'Rosario'),
    (N'Pablo Núñez', N'Rosario'),
    (N'Milagros Suárez', N'Rosario'),
    (N'Emiliano Ibarra', N'Rosario'),
    (N'Constanza Ferreyra', N'Rosario'),
    (N'Javier quinteros', N'Rosario'),
    (N'Laura Benítez', N'Mendoza'), -- homónimo B
    (N'Martín Villegas', N'Mendoza'),
    (N'matías Ortiz', N'Mendoza'),
    (N'Agustina Vera', N'Mendoza'),
    (N'Facundo Lencina', N'Mendoza'),
    (N'Paula gómez', N'Mendoza'),
    (N'Cristian Ochoa', N'Mendoza'),
    (N'Soledad Yáñez', N'Mendoza'),
    (N'Gabriel Fernández', N'Buenos Aires'), -- homónimo A
    (N'valentina Ruiz', N'Buenos Aires'),
    (N'joaquín Medina', N'Buenos Aires'),
    (N'Luciana D''Angelo', N'Buenos Aires'),
    (N'ANDREA BRAVO', N'Buenos Aires'),
    (N'Esteban Quiroz', N'Buenos Aires'),
    (N'Carolina Bustos', N'Buenos Aires'),
    (N'Ramiro Pizarro', N'Buenos Aires'),
    (N'Andrés Lucero', N'Buenos Aires'),
    (N'Verónica Silva', N'Buenos Aires'),
    (N'Jorge Almirón', N'La Plata'),
    (N'agustina Pardo', N'La Plata'),
    (N'Matías Coronel', N'La Plata'),
    (N'Patricia Vallejos', N'La Plata'),
    (N'CRISTIAN ÁLVAREZ', N'Mar del Plata'),
    (N'Rosana Gallo', N'Mar del Plata'),
    (N'Ezequiel Barrios', N'Mar del Plata'),
    (N'Natalia Robles', N'Mar del Plata'),
    (N'PAULA ÑAÑEZ', N'Salta'),
    (N'Walter Condorí', N'Salta'),
    (N'Yesica Ticona', N'Salta'),
    (N'Marcelo Frías', N'Tucumán'),
    (N'Lucrecia abdala', N'Tucumán'),
    (N'Sergio Villarroel', N'Neuquén'),
    (N'RAMIRO TORRES', N'Santa Fe'),
    (N'Carla Domínguez', N'Bahía Blanca');

-- ponemos a los surtidores nombre = {id_estacion.letra_surtidor}

INSERT INTO surtidores (estacion_id, nombre) VALUES
    (1, N'1.a'), (1, N'1.b'), (1, N'1.c'), (1, N'1.d'),
    (2, N'2.a'), (2, N'2.b'), (2, N'2.c'),
    (3, N'3.a'), (3, N'3.b'),
    (4, N'4.a'), (4, N'4.b'), (4, N'4.c'), (4, N'4.d'),
    (5, N'5.a'), (5, N'5.b'), (5, N'5.c'),
    (6, N'6.a'), (6, N'6.b'),
    (7, N'7.a'), (7, N'7.b'), (7, N'7.c'),
    (8, N'8.a'), (8, N'8.b'),
    (9, N'9.a'), (9, N'9.b'), (9, N'9.c'), (9, N'9.d'),
    (10, N'10.a'), (10, N'10.b'), (10, N'10.c'),
    (11, N'11.a'), (11, N'11.b'),
    (12, N'12.a'), (12, N'12.b'), (12, N'12.c'),
    (13, N'13.a'), (13, N'13.b'),
    (14, N'14.a'), (14, N'14.b'), (14, N'14.c'), (14, N'14.d'),
    (15, N'15.a'), (15, N'15.b'), (15, N'15.c'),
    (16, N'16.a'), (16, N'16.b'),
    (17, N'17.a'), (17, N'17.b'), (17, N'17.c'),
    (18, N'18.a'), (18, N'18.b'),
    (19, N'19.a'), (19, N'19.b'), (19, N'19.c'),
    (20, N'20.a'), (20, N'20.b'), (20, N'20.c'), (20, N'20.d');
