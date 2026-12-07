select
    soh.SalesOrderID,
    soh.OrderDate,
    soh.CustomerID,
    soh.TerritoryID,
    soh.SalesPersonID,
    soh.TotalDue
from Sales.SalesOrderHeader as soh
left join Sales.SalesPerson as sp
    on soh.SalesPersonID = sp.BusinessEntityID
where soh.SalesPersonID is null
   or sp.BusinessEntityID is null
