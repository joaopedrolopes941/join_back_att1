create table cliente (
	ID SERIAL primary key,
	nome varchar(255)
);
create table pedido (
	id serial primary key,
	valor decimal(10,2),
	item varchar(255),
	id_cliente integer references cliente(id) on delete cascade
);

INSERT INTO CLIENTE (nome) VALUES ('Vitor'), ('Eric'), ('Ale');
INSERT INTO PEDIDO (item,valor, id_cliente) VALUES ('mouse',89.99, 1);
INSERT INTO PEDIDO (item,valor, id_cliente) VALUES ('caneca',29.75, 2);
INSERT INTO PEDIDO (item,valor, id_cliente) VALUES ('ps5',100.00, 3);

select
c.nome as pessoa
p.item,
p.valor as preco
from
	cliente c
inner join 
	pedido p on c.id = p.id_cliente;