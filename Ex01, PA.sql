DROP DATABASE IF EXISTS db_school;
CREATE DATABASE db_school;
USE db_school;

-- Criação da tabela de cursos
CREATE TABLE tb_curso (
    id_curso BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    carga_horaria INT NOT NULL
);

-- Criação da tabela de alunos
CREATE TABLE tb_aluno (
    id_aluno BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    idade INT NOT NULL,
    id_curso BIGINT NOT NULL,
    CONSTRAINT fk_aluno_curso
        FOREIGN KEY (id_curso)
        REFERENCES tb_curso(id_curso)
);

-- Inserção de cursos
INSERT INTO tb_curso (nome, carga_horaria)
VALUES
("Java", 400),
("MySQL", 80),
("Python", 120),
("HTML", 40),
("CSS", 40),
("JavaScript", 80),
("React", 120),
("Spring Boot", 160),
("Git e GitHub", 20),
("Docker", 40);

-- Inserção de alunos
INSERT INTO tb_aluno (nome, idade, id_curso)
VALUES
("Luiza", 20, 1),
("Camila", 28, 2),
("Lauren", 30, 3),
("Dinah", 27, 4),
("Normani", 28, 2),
("Justin", 20, 1),
("Bazzi", 28, 2),
("Khalid", 30, 3),
("Jeike", 27, 4),
("Arthur", 28, 2);

-- Listar todos os cursos
SELECT * FROM tb_curso;

-- Listar todos os alunos
SELECT * FROM tb_aluno;

-- Filtrar alunos maiores de idade
SELECT * FROM tb_aluno
WHERE idade >= 18;

-- Atualizar a carga horária do curso Java
UPDATE tb_curso
SET carga_horaria = 420
WHERE id_curso = 1;

-- Verificar atualização
SELECT * FROM tb_curso;

-- Remover um aluno
DELETE FROM tb_aluno
WHERE id_aluno = 10;

-- Verificar exclusão
SELECT * FROM tb_aluno;

-- Relacionar alunos e cursos
SELECT
    tb_aluno.nome AS Aluno,
    tb_aluno.idade AS Idade,
    tb_curso.nome AS Curso,
    tb_curso.carga_horaria AS Carga_Horaria
FROM tb_aluno
INNER JOIN tb_curso
ON tb_aluno.id_curso = tb_curso.id_curso;