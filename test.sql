

select * from dbo.Customer


select * from dbo.SalesOrder


--Question 1

select Top 5 c.Name as CustomerName, c.CustomerID,s.TotalAmount as TotalSpent from dbo.Customer c
inner join SalesOrder s
on s.CustomerID = c.CustomerID
order by s.CustomerID

select * from dbo.PurchaseOrder


--Question 2

select s.Name as Supplier_name  ,s.SupplierID ,Count(s.SupplierID) as TotalCount,p.Status as Product_Status  from dbo.Supplier s
inner join dbo.PurchaseOrder p
on p.SupplierID = s.SupplierID
where p.Status='Delivered'
Group by s.SupplierID, s.Name,p.Status


--Question 3

select * from dbo.Product

select * from dbo.PurchaseOrderDetail


select * from dbo.ReturnDetail

select p.ProductID as Product_Id, p.Name as Product_Name ,COUNT(p.ProductID) as Total_Count from dbo.Product p
inner join dbo.ReturnDetail r
on p.ProductID = r.ProductID
Group by p.ProductID,p.Name
	
--Question 4

select MAX(price) as max_price  from dbo.Product
select * from dbo.Product

Select c.CategoryID,c.Name,p.Name,p.Price FROM dbo.Category c
Inner  join dbo.Product p 
ON c.CategoryID = p.CategoryID
WHERE p.Price = 
(
        Select MAX(p2.Price) from dbo.Product p2
        Where p2.CategoryID = p.CategoryID
)
	order by p.CategoryID 


--Question 5

select pur.OrderID, cus.Name as Customer_Name, 
sup.Name as Supplier_Name,pro.Name as Product_Name,
cat.Name as Category_Name,
purd.Quantity as Quantity
from dbo.PurchaseOrder pur
inner join dbo.Supplier sup
on pur.SupplierID = sup.SupplierID
inner join dbo.PurchaseOrderDetail purd
on purd.OrderID = pur.OrderID
inner join dbo.Product pro
inner join dbo.Category cat
on cat.CategoryID = pro.CategoryID
on pro.ProductID=purd.ProductID
inner join dbo.SalesOrderDetail salde
on salde.ProductID = pro.ProductId
inner join dbo.SalesOrder so
on so.OrderID = salde.OrderID
inner join dbo.Customer cus
on cus.CustomerID= so.CustomerID


--Question 6

select * from dbo.PurchaseOrder

select sh.ShipmentID,sh.TrackingNumber as Trackin_Number,
em.Name as Manager_Name, loc.Name as Warehouse_Name,pur.Status as Pur_Status,
pr.Name as Product_Name
from dbo.Shipment sh
inner join dbo.Warehouse war
on war.WarehouseID= sh.WarehouseID
inner join dbo.Employee em
on em.ManagerID =war.ManagerID
inner join dbo.Location loc
on loc.LocationID = war.LocationID
inner join dbo.PurchaseOrder pur
on sh.OrderID = pur.OrderID
inner join dbo.PurchaseOrderDetail purd
on purd.OrderID = pur.OrderID
inner join dbo.Product pr
on pr.ProductID = purd.ProductID
where pur.Status = 'Shipped'
order by sh.ShipmentID



--question 7

With RankedOrders as 
(
select o.CustomerID,c.Name as Customer_Name,o.OrderID,o.TotalAmount,
RANK() OVER (PARTITION BY o.CustomerID ORDER BY o.TotalAmount DESC) as rn
from dbo.SalesOrder o
inner join dbo.Customer c ON o.CustomerID = c.CustomerID
)
select CustomerID,Customer_Name,OrderID,TotalAmount
from RankedOrders 
where rn <= 3
order by CustomerID, TotalAmount desc;

--Question 8 




-- Question 9
select * from dbo.Customer

create view customer_summary as
select cu.CustomerID,cu.Name as CustomerName,
	count(sal.OrderID) as TotalOrders,
    sum(sal.TotalAmount) as TotalAmountSpent,
    max(sal.OrderDate) as LastOrderDate
from dbo.Customer  cu
left join dbo.SalesOrder sal 
on cu.CustomerID = sal.CustomerID
group by cu.CustomerID, cu.Name;

select * from customer_summary


