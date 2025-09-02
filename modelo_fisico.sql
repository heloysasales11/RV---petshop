CREATE DATABASE petshop_db;
USE petshop_db;

CREATE TABLE cliente (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    cpf CHAR(11) UNIQUE NOT NULL,
    telefone VARCHAR(20),
    email VARCHAR(100)
);

CREATE TABLE pet (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    especie ENUM('cachorro','gato','peixe','passaro'),
    raca VARCHAR(100),
    nascimento DATE,
    id_cliente INT,
    FOREIGN KEY (id_cliente) REFERENCES cliente(id)
);

CREATE TABLE servico (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(6,2) NOT NULL,
    duracao_min INT
);

CREATE TABLE agendamento (
    id INT PRIMARY KEY AUTO_INCREMENT,
    data_hora DATETIME NOT NULL,
    status ENUM('agendado','concluido','cancelado') DEFAULT 'agendado',
    id_pet INT NOT NULL,
    id_servico INT NOT NULL,
    FOREIGN KEY (id_pet) REFERENCES pet(id),
    FOREIGN KEY (id_servico) REFERENCES servico(id)
);
