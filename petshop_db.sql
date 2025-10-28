CREATE DATABASE petshop_db;
USE petshop_db;

CREATE TABLE cliente (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    telefone VARCHAR(20),
    email VARCHAR(100)
);

CREATE TABLE pet (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cliente_id INT NOT NULL,
    nome VARCHAR(100) NOT NULL,
    especie ENUM('cachorro','gato','outro') NOT NULL,
    porte ENUM('pequeno','medio','grande') NOT NULL,
    nascimento DATE,
    FOREIGN KEY (cliente_id) REFERENCES cliente(id)
);

CREATE TABLE servico (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL UNIQUE,
    preco DECIMAL(8,2) NOT NULL CHECK (preco >= 0),
    duracao_min INT NOT NULL CHECK (duracao_min > 0)
);

CREATE TABLE agendamento (
    id INT AUTO_INCREMENT PRIMARY KEY,
    pet_id INT NOT NULL,
    servico_id INT NOT NULL,
    data_hora DATETIME NOT NULL,
    status ENUM('agendado','concluido','cancelado') NOT NULL,
    observacoes TEXT,
    FOREIGN KEY (pet_id) REFERENCES pet(id),
    FOREIGN KEY (servico_id) REFERENCES servico(id),
    INDEX idx_data_hora (data_hora)
);

INSERT INTO cliente (nome, cpf, telefone, email) VALUES
('Maria Silva', '123.456.789-00', '11999999999', 'maria@email.com'),
('João Souza', '987.654.321-00', '21988888888', 'joao@email.com'),
('Ana Lima', '111.222.333-44', '31977777777', 'ana@email.com');

INSERT INTO pet (cliente_id, nome, especie, porte, nascimento) VALUES
(1, 'Rex', 'cachorro', 'grande', '2018-05-10'),
(2, 'Mimi', 'gato', 'pequeno', '2020-08-15'),
(3, 'Thor', 'cachorro', 'medio', '2019-12-01');

INSERT INTO servico (nome, preco, duracao_min) VALUES
('Banho', 50.00, 60),
('Tosa', 70.00, 90),
('Vacina', 100.00, 30);

INSERT INTO agendamento (pet_id, servico_id, data_hora, status, observacoes) VALUES
(1, 1, '2025-11-01 10:00:00', 'agendado', 'Banho completo'),
(2, 3, '2025-11-02 14:00:00', 'agendado', 'Vacina anual'),
(3, 2, '2025-11-03 09:30:00', 'agendado', 'Tosa higiênica');