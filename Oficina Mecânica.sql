create database oficina_mecanica;

use oficina_mecanica;

create table clientes (
id_cliente int auto_increment primary key,
nome varchar(100) not null,
email varchar(100) unique,
telefone varchar(50),
cidade varchar(50)
);

create table veiculos (
id_veiculo int auto_increment primary key,
id_cliente int,
foreign key (id_cliente) references clientes(id_cliente),
modelo varchar(100),
placa varchar(10),
ano int(11)
);

create table servicos (
id_servicos int auto_increment primary key,
descricao varchar(150),
categoria varchar(100),
preco decimal(10, 2)
);

create table ordens_servico (
id_ordem int auto_increment primary key,
id_cliente int,
foreign key (id_cliente) references clientes(id_cliente),
id_veiculo int,
foreign key (id_veiculo) references veiculos(id_veiculo),
id_servicos int,
foreign key (id_servicos) references servicos(id_servicos),
data_os date,
quantidade int(11)
);

insert into clientes (nome, email, telefone, cidade) values
('Ana Silva', 'ana.silva@email.com', '(11) 98765-4321', 'Mococa'),
('Bruno Santos', 'bruno.santos@email.com', '(11) 97654-3210', 'Campinas'),
('Carla Oliveira', 'carla.oliveira@email.com', '(11) 96543-2109', 'Aceburgo'),
('Daniel Souza', 'daniel.souza@email.com', '(11) 95432-1098', 'Rio Claro'),
('Eduarda Lima', 'eduarda.lima@email.com', '(11) 94321-0987', 'Bauru');

insert into veiculos (id_cliente, modelo, placa, ano) values
(1, 'Honda Civic', 'ABC1A23', 2020),
(2, 'Toyota Corolla', 'DEF2B34', 2021),
(3, 'Volkswagen Gol', 'GHI3C45', 2019),
(4, 'Chevrolet Onix', 'JKL4D56', 2022),
(5, 'Fiat Argo', 'MNO5E67', 2023);

insert into servicos (descricao, categoria, preco) values
('Troca de óleo', 'Manutenção', 150.00),
('Alinhamento', 'Suspensão', 120.00),
('Balanceamento', 'Pneus', 100.00),
('Troca de pastilhas de freio', 'Freios', 300.00),
('Revisão geral', 'Manutenção', 500.00);

insert into ordens_servico (id_cliente, id_veiculo, id_servicos, data_os, quantidade) values
(1, 1, 1, '2026-11-20', 1),
(2, 2, 2, '2026-11-21', 1),
(3, 3, 3, '2026-11-21', 2),
(4, 4, 4, '2026-11-22', 1),
(5, 1, 5, '2026-11-23', 1);

update veiculos
set ano = ano + 1
where ano < 2019;

delete from veiculos
where modelo = 'Fiat Argo';

select cidade, count(*) as total_cidade from clientes group by cidade;
select categoria, count(*) as total_servicos from servicos group by categoria;
select id_cliente , count(*) > 1 as total_ordens from ordens_servico group by id_cliente;