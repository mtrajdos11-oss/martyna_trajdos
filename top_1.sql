select top 1
SalesOrderID,
SalesOrderNumber,
OrderDate,
TotalDue
from Sales.SalesOrderHeader
order by TotalDue desc