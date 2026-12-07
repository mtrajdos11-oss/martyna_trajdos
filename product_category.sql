select distinct 
pc.Name as product_category
from Production.ProductCategory pc
join Production.ProductSubcategory psc 
on pc.ProductCategoryID = psc.ProductCategoryID
order by product_category