CREATE TABLE clientes (
    id_cliente INT PRIMARY KEY AUTO_INCREMENT,
    nome_cliente VARCHAR(100) NOT NULL,
    cpf_cliente CHAR(11) UNIQUE NOT NULL,
    telefone_cliente VARCHAR(20),
    email_cliente VARCHAR(100)
);

CREATE TABLE pets (
    id_pet INT PRIMARY KEY AUTO_INCREMENT,
    nome_pet VARCHAR(100) NOT NULL,
    especie_pet VARCHAR(50),
    porte_pet VARCHAR(20),
    nascimento_pet DATE,
    id_cliente INT,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);

CREATE TABLE servico (
    id_servico INT PRIMARY KEY AUTO_INCREMENT,
    nome_servico VARCHAR(100) NOT NULL,
    preco_servico DECIMAL(6,2) NOT NULL,
    duracao_min_servico INT
);

CREATE TABLE agendamento (
    id_agendamento INT PRIMARY KEY AUTO_INCREMENT,
    data_hora_agendamento DATETIME NOT NULL,
    status_agendamento ENUM('agendado','concluido','cancelado') DEFAULT 'agendado',
    observacoes_agendamento TEXT,
    id_pet INT NOT NULL,
    id_servico INT NOT NULL,
    FOREIGN KEY (id_pet) REFERENCES pets(id_pet),
    FOREIGN KEY (id_servico) REFERENCES servico(id_servico)
);
