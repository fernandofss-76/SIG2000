delete
from
    pedido_item pi
where
    pi.pedido_id in
    (
        select
            p.id
        from
            pedido p
        where
            p.cod_portal = 4
    );

delete
from
    pedido p
where
    p.cod_portal = 4;

delete
from
    cliente c
where
    c.cod_portal = 4;