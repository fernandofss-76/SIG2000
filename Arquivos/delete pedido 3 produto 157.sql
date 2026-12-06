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
            p.cod_portal = 3
    );

delete
from
    pedido p
where
    p.cod_portal = 3;

delete
from
    estoque e
where
    e.produto_id = 2157;

delete
from
    produto
where
    cod_portal = 157 ;