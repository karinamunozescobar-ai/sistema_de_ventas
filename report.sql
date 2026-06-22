-- =====================================
-- REPORTE SQL - CHALLENGER SISTEMA VENTAS
-- =====================================

-- 1. Mostrar todos los clientes registrados
select * from clientes;


-- 2. Mostrar todos los productos disponibles
select * from productos;

-- 3. Mostrar todas las ventas realizadas
select * from ventas;

-- 4. Mostrar solo nombre y email de clientes
select nombre, email from clientes;

-- 5. Mostrar solo nombre y precio de productos
select nombre, precio from productos;

-- 6. Productos con precio mayor a 50000
select nombre, precio from productos p 
where precio >50000;

-- 7. Ventas realizadas el 2026-04-02
select * from ventas 
where fecha = '2026-04-02';

-- 8. Productos ordenados de mayor a menor precio
select *from productos p 
order by precio desc;

-- 9. Clientes ordenados por nombre
select * from clientes c 
order by nombre asc;

-- 10. Detalles de venta con cantidad >= 2
select * from detalle_venta dv 
where cantidad >= 2;

-- 11. Total de clientes
select count(*) as total_clientes
from clientes c 

-- 12. Total de productos
select count(*) as total_productos
from productos p  

-- 13. Total de ventas
select count(*) as total_ventas
from ventas v 

-- 14. Precio promedio de productos
select avg(precio) as precio_promedio
from productos p ;

-- 15. Suma total de precios de productos
select SUM(precio) as suma_total_precios
from productos p 

-- 16. Mostrar venta + nombre del cliente + fecha
select v.id_venta, c.nombre  , v.fecha
from ventas v
join clientes c on v.id_cliente = c.id_cliente;

-- 17. Mostrar detalle de ventas con id_venta + nombre producto + cantidad
select dv.id_venta, p.nombre  , dv.cantidad
from detalle_venta dv 
join productos p  on dv.id_producto  = p.id_producto ;

-- 18. Mostrar nombre del cliente + id de venta + fecha
select c.nombre , v.id_venta  , v.fecha
from ventas v
join clientes c on v.id_cliente = c.id_cliente;

-- 19. Mostrar nombre del producto + cantidad vendida + id de venta
select p.nombre , dv.cantidad  , dv.id_venta
from detalle_venta dv 
join productos p  on dv.id_producto = p.id_producto ;

-- 20. Mostrar cuántas ventas ha realizado cada cliente
select id_cliente, count (*) as total_ventas
from ventas v 
group by id_cliente;

-- 21. Mostrar solo los clientes con más de una venta
select id_cliente, count (*) as total_ventas
from ventas v 
group by id_cliente
having count (*) > 1;

-- 22. Mostrar cuántas veces aparece cada producto en detalle_venta
select id_producto, count(*) as apariciones
from detalle_venta dv 
group by id_producto ;

-- 23. Mostrar solo los productos que aparecen más de una vez
select id_producto, count(*) as apariciones
from detalle_venta dv 
group by id_producto 
having count (*)>1;

-- 24. Mostrar las ventas que tienen más de un producto asociado
select id_venta, count(id_producto) as total_productos
from detalle_venta dv 
group by id_venta 
having count(id_producto) > 1;

-- 25. Mostrar clientes cuya suma total de unidades compradas sea mayor a 2
select v.id_cliente, SUM(dv.cantidad) as total_unidades
from ventas v 
join detalle_venta dv on v.id_venta = dv.id_venta
group by v.id_cliente 
having SUM(dv.cantidad) > 2;

-- 26. Consulta trampa que no devuelva resultados
select *
from ventas v 
where id_cliente = null;

-- Explicar por qué el resultado vacío es correcto
--null es un valor desconocido, por ende no tiene igualdad.

--BONUS
-- producto más caro
select MAX(precio) from productos

-- cliente con más ventas
select v.id_cliente, SUM(dv.cantidad) as total_ventas
from ventas v 
join detalle_venta dv on v.id_venta = dv.id_venta
group by v.id_cliente 
order by total_ventas desc
limit 1;

-- fecha con más ventas
select v.fecha, SUM(dv.cantidad) as ventas_fecha
from ventas v 
join detalle_venta dv on v.id_venta = dv.id_venta
group by v.fecha
order by ventas_fecha desc
limit 1;
