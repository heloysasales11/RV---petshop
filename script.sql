-- Criação do banco
CREATE DATABASE petshop_db;
USE petshop_db;

-- Tabela cliente
CREATE TABLE cliente (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(100) NOT NULL,
  cpf CHAR(11) NOT NULL,
  telefone VARCHAR(20),
  email VARCHAR(100),
  CONSTRAINT uq_cliente_cpf UNIQUE (cpf),
  CONSTRAINT ck_cliente_cpf_digits CHECK (REGEXP_LIKE(cpf, '^[0-9]{11}$'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tabela servico
CREATE TABLE servico (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(60) NOT NULL,
  preco DECIMAL(10,2) NOT NULL,
  duracao_min INT NOT NULL,
  ativo TINYINT(1) NOT NULL DEFAULT 1,
  CONSTRAINT uq_servico_nome UNIQUE (nome),
  CONSTRAINT ck_servico_preco_nonneg CHECK (preco >= 0),
  CONSTRAINT ck_servico_duracao_pos CHECK (duracao_min > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tabela pet
CREATE TABLE pet (
  id INT AUTO_INCREMENT PRIMARY KEY,
  cliente_id INT NOT NULL,
  nome VARCHAR(60) NOT NULL,
  especie ENUM('cachorro','gato','ave','roedor','reptil','outro') NOT NULL,
  porte ENUM('mini','pequeno','medio','grande','gigante') NOT NULL,
  nascimento DATE NULL,
  CONSTRAINT fk_pet_cliente
    FOREIGN KEY (cliente_id) REFERENCES cliente(id)
    ON UPDATE CASCADE
    ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tabela agendamento
CREATE TABLE agendamento (
  id INT AUTO_INCREMENT PRIMARY KEY,
  pet_id INT NOT NULL,
  servico_id INT NOT NULL,
  data_hora DATETIME NOT NULL,
  status ENUM('agendado','concluido','cancelado') NOT NULL DEFAULT 'agendado',
  observacoes TEXT,
  INDEX idx_agendamento_data_hora (data_hora),
  CONSTRAINT fk_agendamento_pet
    FOREIGN KEY (pet_id) REFERENCES pet(id)
    ON UPDATE CASCADE
    ON DELETE CASCADE,
  CONSTRAINT fk_agendamento_servico
    FOREIGN KEY (servico_id) REFERENCES servico(id)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Sementes de dados

-- Clientes
INSERT INTO cliente (nome, cpf, telefone, email) VALUES
('Ana Souza', '12345678901', '(47) 99999-1111', 'ana.souza@example.com'),
('Bruno Lima', '98765432100', '(47) 98888-2222', 'bruno.lima@example.com'),
('Carla Alves', '11122233344', '(47) 97777-3333', 'carla.alves@example.com');

-- Serviços
INSERT INTO servico (nome, preco, duracao_min, ativo) VALUES
('Banho', 50.00, 60, 1),
('Tosa', 70.00, 90, 1),
('Vacina', 120.00, 30, 1),
('Consulta', 150.00, 30, 1);

-- Pets
INSERT INTO pet (cliente_id, nome, especie, porte, nascimento) VALUES
(1, 'Bidu', 'cachorro', 'pequeno', '2021-05-10'),
(1, 'Mima', 'gato', 'medio', '2020-11-22'),
(2, 'Thor', 'cachorro', 'grande', '2019-03-15');

-- Agendamentos (datas futuras)
INSERT INTO agendamento (pet_id, servico_id, data_hora, status, observacoes) VALUES
(1, 1, '2025-09-10 10:00:00', 'agendado', 'Cliente prefere água morna'),
(2, 2, '2025-09-10 11:30:00', 'agendado', NULL),
(3, 4, '2025-09-11 09:00:00', 'agendado', 'Primeira consulta do Thor');
