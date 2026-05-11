CREATE TABLE clientes (
id INT PRIMARY KEY AUTO_INCREMENT,
nome VARCHAR(100) NOT NULL,
email VARCHAR(100) NOT NULL,
telefone VARCHAR(20)
);

CREATE TABLE produtos (
id INT PRIMARY KEY AUTO_INCREMENT,
nome VARCHAR(100) NOT NULL,
preco DECIMAL(10,2),
estoque INT,
categoria_id INT,
FOREIGN KEY (categoria_id)
REFERENCES categorias(id)
);

CREATE TABLE categorias (
id INT PRIMARY KEY AUTO_INCREMENT,
nome VARCHAR(100) NOT NULL
);



TABELA PEDIDOS
CREATE TABLE pedidos (
id INT PRIMARY KEY AUTO_INCREMENT,
data_pedido DATE,
cliente_id INT,
FOREIGN KEY (cliente_id)
REFERENCES clientes(id)
);


CREATE TABLE itens_pedido (
pedido_id INT,
produto_id INT,
quantidade INT,
PRIMARY KEY (pedido_id, produto_id),
FOREIGN KEY (pedido_id)
REFERENCES pedidos(id),
FOREIGN KEY (produto_id)
REFERENCES produtos(id)
);



-- CLIENTES
INSERT INTO clientes (nome, email, telefone)
VALUES
('João Silva', 'joao@email.com', '11999999999'),
('Maria Souza', 'maria@email.com', '11888888888');

-- CATEGORIAS
INSERT INTO categorias (nome)
VALUES
('Eletrônicos'),
('Informática');

-- PRODUTOS
INSERT INTO produtos (nome, preco, estoque, categoria_id)
VALUES
('Notebook', 3500.00, 10, 2),
('Mouse Gamer', 150.00, 25, 2),
('Smartphone', 2500.00, 8, 1);

-- PEDIDOS
INSERT INTO pedidos (data_pedido, cliente_id)
VALUES
('2025-05-01', 1),
('2025-05-02', 2);

-- ITENS PEDIDO
INSERT INTO itens_pedido (pedido_id, produto_id, quantidade)
VALUES
(1, 1, 1),
(1, 2, 2),
(2, 3, 1);


-- 1. Listar todos os clientes
SELECT * FROM clientes;

-- 2. Listar produtos acima de R$100
SELECT * FROM produtos
WHERE preco > 100;

-- 3. Ordenar produtos pelo preço
SELECT * FROM produtos
ORDER BY preco DESC;

-- 4. Mostrar pedidos com nome do cliente
SELECT pedidos.id, clientes.nome
FROM pedidos
JOIN clientes
ON pedidos.cliente_id = clientes.id;

-- 5. Mostrar produtos e categorias
SELECT produtos.nome AS produto,
       categorias.nome AS categoria
FROM produtos
JOIN categorias
ON produtos.categoria_id = categorias.id;



-- Adicionar coluna
ALTER TABLE clientes
ADD cpf VARCHAR(14);

-- Modificar coluna
ALTER TABLE produtos
MODIFY preco DECIMAL(12,2);

-- Renomear coluna
ALTER TABLE clientes
RENAME COLUMN telefone TO celular;



-- Atualizar preço de produto
UPDATE produtos
SET preco = 4000
WHERE id = 1;

-- Atualizar estoque
UPDATE produtos
SET estoque = 15
WHERE id = 2;



-- Excluir um produto
DELETE FROM produtos
WHERE id = 5;

