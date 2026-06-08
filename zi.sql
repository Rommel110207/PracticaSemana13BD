--identifica los productos que generan mas ingresos en la compañia, Mostrar el top 3 en base a la cantidad de unidades vendidas y precio unitario por mes

select QuantityPerUnit as N'Cantidad de unidades vendidas', UnitPrice as N'Precio unitario' from Products	 order by QuantityPerUnit desc
OFFSET 0 ROWS
FETCH FIRST 3 ROWS ONLY


Select TOP 3  QuantityPerUnit, UnitPrice from Products order by QuantityPerUnit desc


