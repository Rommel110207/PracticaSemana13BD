select * from Orders

select ShipName from Orders
SELECT Orders.OrderID, Employees.EmployeeID, Concat
(Employees.FirstName, ' ', Employees.LastName) as Empleado, Orders.EmployeeID AS Expr1
FROM     Orders INNER JOIN
                  Employees ON Orders.EmployeeID = Employees.EmployeeID




SELECT Orders.OrderID, Employees.FirstName, Employees.LastName, Orders.RequiredDate
FROM     Orders INNER JOIN
                  Employees ON Orders.EmployeeID = Employees.EmployeeID

--Cantidad de pedidos por empleado
SELECT Employees.EmployeeID, Concat (Employees.FirstName, ' ', Employees.LastName) as Empleado, count(*) as N'Cantidad de pedidos' FROM     Orders INNER JOIN
                  Employees ON Orders.EmployeeID = Employees.EmployeeID group by Employees.EmployeeID, Employees.FirstName, Employees.LastName order by [Cantidad de pedidos] desc




