select CompanyName as N'Nombre de empresa', ContactName as N'Nombre de contacto',Phone as N'Telefono'  from Customers  where City  IN ('London') 

select * from Products where Unitprice>50 order by UnitPrice desc

select FirstName as N'Nombre', LastName as N'Apellido', HireDate as N'Fecha de contratacion' from Employees where HireDate > '1994-01-01' order by HireDate asc


select * from Employees
