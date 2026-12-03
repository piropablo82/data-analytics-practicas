
use Ventas_Tech_DB

--Consulta 1 — Resumen ejecutivo mensual
go
select 
	sum(cantidad * precio_unitario) as total_facturado,
	count(*) as cantidad_pedidos,
	avg(cantidad * precio_unitario) as ticket_promedio,
	year(fecha_venta) as anio, 
	MONTH(fecha_venta) as mes

from ventas
group by year(fecha_venta), MONTH(fecha_venta)


--Consulta 2 — Ranking de productos
go
select top 5
	id_producto,
	sum(cantidad * precio_unitario) as total_facturado,
	sum(cantidad) as unidades_vendidas

from ventas
group by id_producto
order by sum(cantidad * precio_unitario) desc


--Consulta 3 — Clientes recurrentes
go
select 
	id_cliente,
	count(*) as cantidad_pedidos,
	sum(cantidad * precio_unitario) as total_gastado
from ventas
group by id_cliente
having count(*) > 1


--Consulta 4 — Productos por encima/por debajo del promedio
go
with ventas_producto as (
    select 
        id_producto,
		year(fecha_venta) as anio,
        month(fecha_venta) as mes,
        sum(cantidad * precio_unitario) as total_facturado
    from ventas
    group by id_producto, year(fecha_venta), month(fecha_venta)
)

select 
	anio,
    mes,
	id_producto,
    case when total_facturado > (select avg(total_facturado) from ventas_producto)
            then 'Por encima'
            else 'Por debajo'
    end as evaluacion_promedio
from ventas_producto
order by anio, mes



--El 100% de los clientes tuvieron recurrencia
--En el 66% de los productos, la facturación fue por debajo del promedio
--El ticket promedio del mes de marzo fue de 644.40
