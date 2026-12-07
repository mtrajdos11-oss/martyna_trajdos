select
    p.ProductID,
    p.Name as ProductName,
    p.ProductNumber,
    p.ProductSubcategoryID,
    ps.Name as SubcategoryName,
    pc.Name as CategoryName
from Production.Product as p
left join Production.ProductSubcategory as ps
    on p.ProductSubcategoryID = ps.ProductSubcategoryID
left join Production.ProductCategory as pc
    on ps.ProductCategoryID = pc.ProductCategoryID
where p.ProductSubcategoryID is null;