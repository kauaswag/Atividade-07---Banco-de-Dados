CREATE TABLE cliente (
    cod_cli   INTEGER PRIMARY KEY,
    nome      VARCHAR(40) NOT NULL,
    cpf       VARCHAR(11) UNIQUE,
    rua       VARCHAR(30),
    num       VARCHAR(10),
    bairro    VARCHAR(30),
    cidade    VARCHAR(30),
    uf        VARCHAR(2),
    cep       VARCHAR(8)
);

CREATE TABLE passagem (
    num            INTEGER PRIMARY KEY,
    valor          NUMERIC(8,2) NOT NULL,
    poltrona       INTEGER NOT NULL,
    data_compra    DATE,
    tipo_cartao    VARCHAR(20),
    num_cartao     VARCHAR(30) NOT NULL,
    cod_cli        INTEGER NOT NULL,
    CONSTRAINT fk_passagem_cliente
        FOREIGN KEY (cod_cli)
        REFERENCES cliente (cod_cli)
);

CREATE TABLE rota (
    num_voo      VARCHAR(30) PRIMARY KEY,
    rota         VARCHAR(60) NOT NULL,
    num_passagem INTEGER NOT NULL,
    CONSTRAINT fk_rota_passagem
        FOREIGN KEY (num_passagem)
        REFERENCES passagem (num)
);



INSERT INTO cliente (cod_cli, nome, cpf, rua, num, bairro, cidade, uf, cep) VALUES
(1, 'Eduardo Silva', '12345678901', 'Rua A', '10', 'Centro', 'São Paulo', 'SP', '01000000'),
(2, 'Maria Souza', '12345678902', 'Rua Cecilia', '20', 'Bela Vista', 'São Paulo', 'SP', '02000000'),
(3, 'Carlos Pereira', '12345678903', 'Rua B', '30', 'Centro', 'Rio de Janeiro', 'RJ', '03000000'),
(4, 'Ana Eduarda', '12345678904', 'Rua C', '40', 'Copacabana', 'Rio de Janeiro', 'RJ', '04000000'),
(5, 'Gustavo Lima', '12345678905', 'Rua D', '50', 'Savassi', 'Belo Horizonte', 'MG', '05000000');

INSERT INTO passagem (num, valor, poltrona, data_compra, tipo_cartao, num_cartao, cod_cli) VALUES
(1, 150.00, 10, '2024-01-10', 'credito', '1111222233334444', 1),
(2, 200.00, 12, '2024-02-15', 'debito',  '5555666677778888', 2),
(3, 300.00, 5,  '2024-03-20', 'credito', '9999000011112222', 3),
(4, 180.00, 8,  '2024-04-25', 'credito', '3333444455556666', 4),
(5, 220.00, 15, '2024-05-30', 'debito',  '7777888899990000', 5);

INSERT INTO rota (num_voo, rota, num_passagem) VALUES
('V001', 'São Paulo - Rio de Janeiro', 1),
('V002', 'Rio de Janeiro - Belo Horizonte', 2),
('V003', 'São Paulo - Curitiba', 3),
('V004', 'Belo Horizonte - São Paulo', 4),
('V005', 'Curitiba - São Paulo', 5);


-- 1. Códigos dos clientes que contêm o nome EDUARDO
SELECT cod_cli
FROM cliente
WHERE nome ILIKE '%eduardo%';

-- 2. Clientes com código maior ou igual a 2
SELECT *
FROM cliente
WHERE cod_cli >= 2;

-- 3. Número do voo de todas as rotas que contenham São Paulo
SELECT num_voo
FROM rota
WHERE rota ILIKE '%são paulo%';

-- 4. Clientes que moram no estado de SP ou na 'Rua Cecilia'
SELECT *
FROM cliente
WHERE uf = 'SP'
   OR rua = 'Rua Cecilia';

-- 5. Código e nome dos clientes em ordem crescente pelo nome
SELECT cod_cli, nome
FROM cliente
ORDER BY nome ASC;

-- 6. Código e nome dos clientes em ordem decrescente pelo código
SELECT cod_cli, nome
FROM cliente
ORDER BY cod_cli DESC;

-- 7. Clientes que NÃO moram em SP, ordenados por estado (crescente) e nome (decrescente)
SELECT *
FROM cliente
WHERE uf <> 'SP'
ORDER BY uf ASC, nome DESC;

-- 8. Nomes dos clientes com código entre 2 e 5
SELECT nome
FROM cliente
WHERE cod_cli BETWEEN 2 AND 5;

-- 9. Nomes de clientes que contenham a letra E
SELECT nome
FROM cliente
WHERE nome ILIKE '%e%';

-- 10. Nomes de clientes que não comecem com a letra G
SELECT nome
FROM cliente
WHERE nome NOT ILIKE 'g%';

-- 11. Estados que começam com M
SELECT DISTINCT uf
FROM cliente
WHERE uf ILIKE 'm%';

-- Seleção com Junções:

--Selecione o nome do cliente e seu respectivo número da passagem e poltrona
--Ordenando pelo nome e número da passagem em ordem crescente.

select c.nome,p.num,p.poltrona
from cliente c,passagem p
where c. cod_cli = p.cod_cli --integridade referencial
order by c.nome, p.num asc;

--Selecione o nome do cliente e seu respectivo número da passagem,
--poltrona e número do voo.
select c.nome, p.num, p.poltrona, r.num_voo
from cliente c, passagem p, rota r
where c.cod_cli = p.cod_cli and p.num = r.num_passagem; --integridade referencial

--Selecione o número da passagem, poltrona, rota e numero do voo do cliente 'JONAS'.
select p.num, p.poltrona, r.num_voo
from cliente c, passagem p, rota r
where c.cod_cli = p.cod_cli
and p.num = r.num_passagem
and c.nome = 'Eduardo Silva';

--Selecione o número da passagem, poltrona, rota e número do voo do cliente Jonas
--cujo valor seja maior que R$150,00.
select p.num, p.poltrona, r.num_voo
from cliente c, passagem p, rota r
where c.cod_cli = p.cod_cli
and p.num = r.num_passagem
and c.nome = 'Eduardo Silva'
and valor > 100;






