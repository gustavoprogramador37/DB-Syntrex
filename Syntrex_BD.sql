create database Syntrex_BD;

use Syntrex_BD;

CREATE TABLE usuario (
    id_usuario INT PRIMARY KEY,
    email VARCHAR(255),
    senha VARCHAR(255)
);

-- Tabela: tb_funcionario
CREATE TABLE tb_funcionario (
    id_funcionario INT PRIMARY KEY,
    matricula VARCHAR(50),
    nome_func VARCHAR(255),
    funcao VARCHAR(100),
    status VARCHAR(50)
);

-- Tabela: tb_treinamento
CREATE TABLE tb_treinamento (
    id_treinamento INT PRIMARY KEY,
    vencimento DATE,
    nome_treinamento VARCHAR(255)
);

-- Tabela: tb_func_treinamento
CREATE TABLE tb_func_treinamento (
    id_func_treinamento INT PRIMARY KEY,
    fk_tb_funcionario_id_funcionario INT,
    fk_tb_treinamento_id_treinamento INT,
    status_treinamento VARCHAR(50),
    data_conclusao DATE,
    data_vencimento DATE,
    FOREIGN KEY (fk_tb_funcionario_id_funcionario) REFERENCES tb_funcionario(id_funcionario),
    FOREIGN KEY (fk_tb_treinamento_id_treinamento) REFERENCES tb_treinamento(id_treinamento)
);

-- Tabela: tb_exame
CREATE TABLE tb_exame (
    id_exame INT PRIMARY KEY,
    vencimento DATE,
    nome_exame VARCHAR(255)
);

-- Tabela: tb_func_exame
CREATE TABLE tb_func_exame (
    id_func_exame INT PRIMARY KEY,
    fk_tb_funcionario_id_funcionario INT,
    fk_tb_exame_id_exame INT,
    status_exame VARCHAR(50),
    data_conclusao DATE,
    data_vencimento DATE,
    FOREIGN KEY (fk_tb_funcionario_id_funcionario) REFERENCES tb_funcionario(id_funcionario),
    FOREIGN KEY (fk_tb_exame_id_exame) REFERENCES tb_exame(id_exame)
);

-- Funcionários e seus Treinamentos --
SELECT 
    f.id_funcionario,
    f.nome_func,
    t.nome_treinamento,
    ft.status_treinamento,
    ft.data_conclusao,
    ft.data_vencimento
FROM tb_funcionario f
INNER JOIN tb_func_treinamento ft ON f.id_funcionario = ft.fk_tb_funcionario_id_funcionario
INNER JOIN tb_treinamento t ON ft.fk_tb_treinamento_id_treinamento = t.id_treinamento;

-- Funcionários e seus Exames --

SELECT 
    f.id_funcionario,
    f.nome_func,
    e.nome_exame,
    fe.status_exame,
    fe.data_conclusao,
    fe.data_vencimento
FROM tb_funcionario f
INNER JOIN tb_func_exame fe ON f.id_funcionario = fe.fk_tb_funcionario_id_funcionario
INNER JOIN tb_exame e ON fe.fk_tb_exame_id_exame = e.id_exame;

-- Todos os Treinamentos com os respectivos Funcionários --

SELECT 
    t.nome_treinamento,
    f.nome_func,
    ft.status_treinamento,
    ft.data_conclusao
FROM tb_treinamento t
INNER JOIN tb_func_treinamento ft ON t.id_treinamento = ft.fk_tb_treinamento_id_treinamento
INNER JOIN tb_funcionario f ON f.id_funcionario = ft.fk_tb_funcionario_id_funcionario;

-- Todos os Exames com os respectivos Funcionários --

SELECT 
    e.nome_exame,
    f.nome_func,
    fe.status_exame,
    fe.data_conclusao
FROM tb_exame e
INNER JOIN tb_func_exame fe ON e.id_exame = fe.fk_tb_exame_id_exame
INNER JOIN tb_funcionario f ON f.id_funcionario = fe.fk_tb_funcionario_id_funcionario;
