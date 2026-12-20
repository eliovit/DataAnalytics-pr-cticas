USE ventas_tech_db;



--CONSULTA 1: Vista base del proyecto utilizando INNER JOIN--
--Combinamos Tabla Ventas con Tabla Productos, Clientes y Categorías--
SELECT
V.id_cliente,
V.fecha_venta,
C.nombre AS Nombre_Cliente,
C.ciudad AS Ciudad,
P.nombre_producto AS Producto,
Cat.nombre_categoria AS Categoría,
Cat.descripcion AS Descripción,
V.cantidad,
V.precio_unitario,
(V.precio_unitario * V.cantidad) AS Total_venta
FROM Ventas AS V
INNER JOIN Productos AS P
ON V.id_producto = P.id_producto
INNER JOIN Clientes AS C
ON V.id_cliente = C.id_cliente
INNER JOIN Categorias AS Cat
ON P.id_categoria = Cat.id_categoria
ORDER BY V.id_cliente ASC;



--(Inserción de datos para consulta 2 y 3)--
INSERT INTO clientes (id_cliente, nombre, email, ciudad, fecha_registro) VALUES
  (6, 'Julián Ortiz', 'julian@mail.com', 'Salta',   '2024-03-20'),
  (7, 'Sofía Paz',    'sofia@mail.com',  'Neuquén', '2024-03-22');
INSERT INTO productos (id_producto, nombre_producto, id_categoria, precio, stock, activo) VALUES
  (7, 'Webcam HD', 2, 65.00, 25, 1);



--CONSULTA 2: Clientes sin ventas utilizando LEFT JOIN--
--Consultamos los clientes sin ventas detectadas para el área de CRM--
SELECT
C.nombre AS Nombre_Cliente,
C.email,
C.fecha_registro
FROM Clientes AS C
LEFT JOIN Ventas as V
ON C.id_cliente = V.id_cliente
WHERE V.id_venta IS NULL;
--RESULTADOS: Encontramos 2 clientes que no tienen compras realizadas, ambos se registraron en Marzo de 2024.--



--CONSULTA 3: Productos sin ventas utilizando LEFT JOIN--
--Consultamos los productos sin ventas detectadas para el área de Productos--
SELECT
P.nombre_producto AS Producto,
Cat.nombre_categoria AS Categoría,
P.precio AS Precio
FROM Productos as P
INNER JOIN Categorias as Cat
ON P.id_categoria = Cat.id_categoria
LEFT JOIN Ventas as V
ON P.id_producto = V.id_producto
WHERE V.id_venta IS NULL;
--RESULTADOS: Encontramos que la Webcam HD de la categoría Accesorios no registra ninguna venta.--


--CONSULTA 4: Consolidado por canal utilizando UNION ALL--
--Consultamos a través de qué canal se realizaron las compras (Online o Presencial) tomando como base la fecha de la compra (Antes o después del 08 de Marzo de 2024)--
SELECT
Canal,
SUM(Total) AS Total_Canal
FROM
	(SELECT 
	fecha_venta,
	(cantidad * precio_unitario) AS Total,
	'Online' AS Canal
	FROM Ventas
	WHERE fecha_venta <= '2024-03-08'
UNION ALL
	SELECT 
	fecha_venta,
	(cantidad * precio_unitario) AS Total,
	'Presencial' AS Canal
	FROM Ventas
	WHERE fecha_venta > '2024-03-08')
AS Consolidado
GROUP BY Canal;
--RESULTADO: Encontramos que la mayor cantidad de ventas se realizó de manera Online sólo por 16 puntos de diferencia contra Presencial.--





