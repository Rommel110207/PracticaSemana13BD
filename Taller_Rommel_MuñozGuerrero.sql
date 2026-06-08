select * from sys.tables

--El departamento de marketing necesita saber qué líneas de productos son las más rentables para asignar su presupuesto de publicidad del próximo trimestre.


select p.ProductName as N'Nombre Producto', sum(od.UnitPrice * od.Quantity * (1 - od.Discount)) as PresupuestoPublicidad from Products p inner join [Order Details] od on p.ProductID = od.ProductID group by p.ProductName order by PresupuestoPublicidad desc

/* Recursos Humanos y Logística quieren evaluar la carga de trabajo de los representantes de ventas y el costo promedio de los envíos que gestionan.

Genera un reporte que muestre el nombre completo del empleado (concatenando nombre y apellido), la cantidad total de órdenes que ha procesado y el costo promedio del flete (Freight) de sus órdenes. Agrupa por empleado.

*/

select concat(e.FirstName, ' ', e.LastName) as N'Nombre Completo', count(o.OrderID) as N'Cantidad de Ordenes', avg(o.Freight) as N'Costo Promedio de Envío' from Employees e inner join Orders o on e.EmployeeID = o.EmployeeID group by concat(e.FirstName, ' ', e.LastName) order by [Cantidad de Ordenes] desc	 




/* El departamento de compras está reevaluando los contratos con los proveedores y necesita un resumen rápido del catálogo que ofrece cada uno, identificando sus rangos de precios.
Crea una consulta que liste el nombre de la compañía proveedora
la cantidad total de productos distintos que nos suministran, el precio del producto más barato y el precio del producto más caro que ofrecen. Filtra para mostrar solo a los proveedores que nos suministran 3 o más productos.


*/