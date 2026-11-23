-- DATA --

-- hora de agora --
select now();
-- dia de hoje --
select curdate();
-- apenas a hora atual --
select curtime();
-- ano --
select year(now());
-- mês --
select month('2024-10-15');
-- dia -- 
select day('2024-10-15');
-- soma dia, mes e ano --
select date_add(now(), interval 7 day);
-- difença entre datas --
select datediff(now(), '2010-03-11');

-- Números --


-- valor absoluto --
select abs(-50);
-- arredonda valor --
select round(rand(), 2);
-- arredonda pra cima --
select ceil(9.1);
-- arredonda pra baixo --
select floor(9.9);
-- potencia --
select pow(2, 3);
-- numero aleatório --
select rand();

-- STRING --

-- converter para maiusculo --
select upper('gabriel');
-- converte para minusculo --
select lower('GABRIEL');
-- tamanho do texto --
select length('sql');
-- junta textos --
select concat('nome', '-', 'email');
-- recorta texto --
select substring('nome', 1,3);
-- substitui parte do texto -- 
select replace('nome da Silva', 'Silva', 'S.');
-- remove espaços extras --
select trim('João');

-- Agregação --

-- conta registros --
select count(*) as total_clientes from clientes;
-- soma valores --
select sum(preco) from produtos;
-- média --
select avg(preco) from produtos;
-- menor valor --
select min(preco) from produtos;
-- maior valor --
select max(preco) from produtos;

-- group by --
alter table produtos add column categoria varchar(50);

select categoria, count(*) as total_produtos
from produtos
group by categoria;

select categoria, avg(preco) as media_preco
from produtos
group by categoria; 

select categoria, min(preco) as min_preco , max(preco) as max_preco
from produtos
group by categoria;

select categoria, count(*) as total
from produtos
group by categoria
having count(*) > 2;