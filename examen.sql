--Se requiere conocer el nombre de la empresa cliente, el nombre completo del empleado que atendió el pedido y la cantidad total de pedidos registrados, considerando únicamente los pedidos realizados entre 1997 y 1998 y enviados a los países USA, UK y Germany. Los resultados deben agruparse por cliente y empleado.
SELECT 
	c.CompanyName AS NombreEmpresaCliente,
	CONCAT(e.FirstName, ' ', e.LastName) AS NombreCompletoEmpleado,
	COUNT(o.OrderID) AS CantidadTotalPedidos
	FROM
	dbo.Orders o
	INNER JOIN dbo.Customers c ON o.CustomerID = c.CustomerID
	INNER JOIN dbo.Employees e ON o.EmployeeID = e.EmployeeID
	WHERE
	o.OrderDate >= '1997-01-01' AND o.OrderDate <= '1998-12-31'
	AND o.ShipCountry IN ('USA', 'UK', 'Germany')
	GROUP BY c.CompanyName, CONCAT(e.FirstName, ' ', e.LastName) 

	--Se solicita encontrar el nombre de la categoría, la cantidad de productos vendidos y el promedio del precio unitario registrado en el detalle del pedido, considerando únicamente productos cuyo precio en la tabla Products se encuentre entre 10 y 50. Incluya solo registros de productos pertenecientes a categorías cuyos nombres comiencen con las letras B o C. Los resultados deben agruparse por categoria.

	select c.CategoryName AS NombreCategoria,
	COUNT(od.ProductID) AS CantidadProductosVendidos,
	AVG(od.UnitPrice) AS PromedioPrecioUnitario
	FROM dbo.[Order Details] od
	INNER JOIN dbo.Products p ON od.ProductID = p.ProductID
	INNER JOIN dbo.Categories c ON p.CategoryID = c.CategoryID
	WHERE p.UnitPrice >= 10 AND p.UnitPrice <= 50
	AND c.CategoryName LIKE 'B%' OR c.CategoryName LIKE 'C%'
	GROUP BY c.CategoryName


	-- Encuentre el nombre completo del empleado, el país de envio y la suma total del freight de los pedidos, considerando únicamente pedidos realizados en los años 1997 y 1998 y enviados a Brasil, México y Francia. Muestre además la cantidad total de pedidos asociados a cada empleado y país. Los resultados deben agruparse por empleado y país de envío.

	select CONCAT(e.FirstName, ' ', e.LastName) AS NombreCompletoEmpleado,
	o.ShipCountry AS PaisEnvio,
	SUM(o.Freight) AS SumaTotalFreight,
	COUNT(o.OrderID) AS CantidadTotalPedidos
	FROM dbo.Orders o
	INNER JOIN dbo.Employees e ON o.EmployeeID = e.EmployeeID
	WHERE o.OrderDate >= '1997-01-01' AND o.OrderDate <= '1998-12-31'
	AND o.ShipCountry IN ('Brazil', 'Mexico', 'France')
	GROUP BY CONCAT(e.FirstName, ' ', e.LastName), o.ShipCountry order by CantidadTotalPedidos DESC

	--El equipo de mercadeo necesita identificar los productos que generan más ingresos en la compañía. Mostrar el top 3 en base a la cantidad de unidades vendidas y el precio unitario por mes

	Select TOP 3 p.ProductName AS NombreProducto,
	SUM(od.Quantity) AS UnidadesVendidas,
	od.UnitPrice AS PrecioUnitario,
	DATEPART(MONTH, o.OrderDate) AS Mes
	FROM dbo.[Order Details] od
	INNER JOIN dbo.Products p ON od.ProductID = p.ProductID
	INNER JOIN dbo.Orders o ON od.OrderID = o.OrderID
	WHERE o.OrderDate >= '1997-01-01' AND o.OrderDate <= '1998-12-31'
	GROUP BY p.ProductName, od.UnitPrice, DATEPART(MONTH, o.OrderDate)
	order by Mes desc, UnidadesVendidas desc

--Obtener los nombres y ciudades de los clientes ubicados en las capitales de moda: Londres, París o Madrid, Recupere los datos donde el título de contacto contenga la palabra "Manager". Evite utilizar el uso excesivo del OR.

SELECT CompanyName AS NombreCliente, City AS Ciudad
FROM dbo.Customers
WHERE City IN ('London', 'Paris', 'Madrid')
AND ContactTitle LIKE '%Manager%'
order by Ciudad asc


--El departamento de de RRHH requiere conocer a los 2 mejores vendedores de la compañía, considerando a los dos empleados con más tiempo de contratación y que además han realizado la mayor cantidad de ventas.

SELECT TOP 2 CONCAT(e.FirstName, ' ', e.LastName) AS NombreCompletoEmpleado,
DATEDIFF(YEAR, e.HireDate, GETDATE()) AS AñosContratacion,
COUNT(o.OrderID) AS CantidadVentas
FROM dbo.Employees e
INNER JOIN dbo.Orders o ON e.EmployeeID = o.EmployeeID
WHERE e.HireDate <= '1997-01-01'
GROUP BY CONCAT(e.FirstName, ' ', e.LastName), e.HireDate
ORDER BY CantidadVentas DESC, AñosContratacion DESC


--El área de operaciones necesita conocer a los 2 transportistas más utilizados, considerando aquellos que han gestionado el mayor número de envios.

SELECT TOP 2 s.CompanyName AS NombreTransportista,
COUNT(o.OrderID) AS CantidadEnvios
FROM dbo.Shippers s
INNER JOIN dbo.Orders o ON s.ShipperID = o.ShipVia
GROUP BY s.CompanyName
ORDER BY CantidadEnvios DESC


	

	

