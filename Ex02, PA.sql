DROP DATABASE IF EXISTS db_empresa;

CREATE DATABASE db_empresa;
USE db_empresa;

-- Criação da tabela de departamentos
CREATE TABLE tb_departamento (
    id_departamento BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);

-- Criação da tabela de funcionários
CREATE TABLE tb_funcionario (
    id_funcionario BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    salario DECIMAL(10,2) NOT NULL,
    id_departamento BIGINT NOT NULL,
    CONSTRAINT fk_funcionario_departamento
        FOREIGN KEY (id_departamento)
        REFERENCES tb_departamento(id_departamento)
);

-- Inserção de dados na tabela de departamentos
INSERT INTO tb_departamento (nome)
VALUES
("Tecnologia"),
("Recursos Humanos"),
("Financeiro"),
("Marketing"),
("Vendas"),
("Logística"),
("Jurídico"),
("Compras"),
("Atendimento"),
("Administrativo");

-- Inserção de dados na tabela de funcionários
INSERT INTO tb_funcionario (nome, salario, id_departamento)
VALUES
("Luiza", 5000.00, 1),
("Camila", 3200.00, 2),
("Lauren", 4500.00, 3),
("Dinah", 3800.00, 4),
("Normani", 4200.00, 5),
("Justin", 3000.00, 6),
("Bazzi", 2800.00, 7),
("Khalid", 5500.00, 1),
("Jeike", 2500.00, 9),
("Arthur", 3100.00, 10);

-- Listar todos os departamentos
SELECT * FROM tb_departamento;

-- Listar todos os funcionários
SELECT * FROM tb_funcionario;

-- Filtrar funcionários com salário maior que 3500
SELECT * FROM tb_funcionario
WHERE salario > 3500;

-- Atualizar o salário do funcionário de ID 1
UPDATE tb_funcionario
SET salario = 5200.00
WHERE id_funcionario = 1;

-- Verificar atualização
SELECT * FROM tb_funcionario;

-- Remover o funcionário de ID 10
DELETE FROM tb_funcionario
WHERE id_funcionario = 10;

-- Verificar exclusão
SELECT * FROM tb_funcionario;

-- Relacionar funcionários e departamentos
SELECT
    tb_funcionario.nome AS Funcionario,
    tb_funcionario.salario AS Salario,
    tb_departamento.nome AS Departamento
FROM tb_funcionario
INNER JOIN tb_departamento
ON tb_funcionario.id_departamento = tb_departamento.id_departamento;