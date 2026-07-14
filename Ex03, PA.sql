DROP DATABASE IF EXISTS db_loja;

CREATE DATABASE db_loja;
USE db_loja;

-- Criação da tabela de categorias
CREATE TABLE tb_categoria (
    id_categoria BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);

-- Criação da tabela de produtos
CREATE TABLE tb_produto (
    id_produto BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    id_categoria BIGINT NOT NULL,
    CONSTRAINT fk_produto_categoria
        FOREIGN KEY (id_categoria)
        REFERENCES tb_categoria(id_categoria)
);

-- Inserção de dados na tabela de categorias
INSERT INTO tb_categoria (nome)
VALUES
("Informática"),
("Eletrônicos"),
("Livros"),
("Games"),
("Móveis"),
("Eletrodomésticos"),
("Papelaria"),
("Esportes"),
("Moda"),
("Acessórios");

-- Inserção de dados na tabela de produtos
INSERT INTO tb_produto (nome, preco, id_categoria)
VALUES
("Notebook", 4500.00, 1),
("Mouse Gamer", 180.00, 1),
("Smart TV", 3200.00, 2),
("Livro Java", 89.90, 3),
("PlayStation 5", 4200.00, 4),
("Cadeira Gamer", 950.00, 5),
("Geladeira", 3800.00, 6),
("Caderno", 35.00, 7),
("Bicicleta", 1800.00, 8),
("Boné", 79.90, 9);

-- Listar todas as categorias
SELECT * FROM tb_categoria;

-- Listar todos os produtos
SELECT * FROM tb_produto;

-- Filtrar produtos com preço maior que 2500
SELECT * FROM tb_produto
WHERE preco > 2500;

-- Atualizar o preço do produto de ID 1
UPDATE tb_produto
SET preco = 4300.00
WHERE id_produto = 1;

-- Verificar atualização
SELECT * FROM tb_produto;

-- Remover o produto de ID 10
DELETE FROM tb_produto
WHERE id_produto = 10;

-- Verificar exclusão
SELECT * FROM tb_produto;

-- Relacionar produtos e categorias
SELECT
    tb_produto.nome AS Produto,
    tb_produto.preco AS Preco,
    tb_categoria.nome AS Categoria
FROM tb_produto
INNER JOIN tb_categoria
ON tb_produto.id_categoria = tb_categoria.id_categoria;