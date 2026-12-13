DROP DATABASE sistema_estacionamento;
CREATE DATABASE IF NOT EXISTS sistema_estacionamento;
USE sistema_estacionamento;

CREATE TABLE tipo_usuario (
    id INT AUTO_INCREMENT,
    nome VARCHAR(30) NOT NULL,
    modulo_administrativo VARCHAR(1) NOT NULL,
    modulo_atendimento VARCHAR(1) NOT NULL,
    modulo_operacao VARCHAR(1) NOT NULL,
    PRIMARY KEY (id)
);

CREATE TABLE usuario (
    id INT AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    senha VARCHAR(128) NOT NULL,
    id_tipo_usuario INT NOT NULL,
    PRIMARY KEY (id),
    FOREIGN KEY (id_tipo_usuario) REFERENCES tipo_usuario (id)
);

CREATE TABLE cliente (
	id INT AUTO_INCREMENT,
	nome VARCHAR(100) NOT NULL,
	cpf	VARCHAR(11)	NOT NULL UNIQUE,
	telefone VARCHAR(15) NOT NULL,
	email VARCHAR(100),
	PRIMARY KEY(id)
);

CREATE TABLE veiculo (
	id INT AUTO_INCREMENT,
	placa VARCHAR(7) NOT NULL UNIQUE,
	modelo VARCHAR(60)	NOT NULL,
	cor	VARCHAR(30)	NOT NULL,
	tipo ENUM('CARRO','MOTO','CAMINHAO') NOT NULL,
	cliente_id	INT	NOT NULL,
	PRIMARY KEY(id),
    FOREIGN KEY(cliente_id) REFERENCES cliente(id)
);

CREATE TABLE vaga (
	id INT AUTO_INCREMENT,
	numero VARCHAR(10) NOT NULL UNIQUE,
	setor VARCHAR(30) NOT NULL,
	tipo ENUM('CARRO','MOTO','CAMINHAO','PCD') NOT NULL,
	status ENUM('LIVRE','OCUPADA','MANUTENCAO')  NOT NULL DEFAULT 'LIVRE',
	PRIMARY KEY(id)
);

CREATE TABLE movimentacao (
	id INT AUTO_INCREMENT,
	veiculo_id INT NOT NULL,
	vaga_id	INT	NOT NULL,
	usuario_id	INT NOT NULL,
	data_entrada DATETIME NOT NULL,
	data_saida DATETIME	NULL,
	valor DECIMAL(10,2)	NULL,
    PRIMARY KEY(id),
    FOREIGN KEY(veiculo_id) REFERENCES veiculo(id),
    FOREIGN KEY(vaga_id) REFERENCES vaga(id),
    FOREIGN KEY(usuario_id) REFERENCES usuario(id)
);

CREATE OR REPLACE VIEW vw_movimentacao_detalhe AS
SELECT m.id, m.veiculo_id, m.vaga_id, m.usuario_id,
       m.data_entrada, m.data_saida, m.valor,
       v.placa  AS veiculo_placa,
       g.numero AS vaga_numero,
       u.nome   AS usuario_nome
FROM movimentacao m
JOIN veiculo v ON v.id = m.veiculo_id
JOIN vaga g    ON g.id = m.vaga_id
JOIN usuario u ON u.id = m.usuario_id;

CREATE OR REPLACE VIEW vw_veiculo_detalhe AS
SELECT v.id, v.placa, v.modelo, v.cor, v.tipo, v.cliente_id,
       c.nome AS cliente_nome
FROM veiculo v
JOIN cliente c ON c.id = v.cliente_id;

CREATE OR REPLACE VIEW vw_usuario_detalhe AS
SELECT u.id, u.nome, u.email, u.senha, u.id_tipo_usuario,
       t.nome AS tipo_usuario_nome
FROM usuario u
JOIN tipo_usuario t ON t.id = u.id_tipo_usuario;



INSERT INTO tipo_usuario VALUES (1, 'Sem acesso', 'N', 'N', 'N');
INSERT INTO tipo_usuario VALUES (2, 'Administrador', 'S', 'S', 'S');
 
INSERT INTO usuario (id, nome, email, senha, id_tipo_usuario)
VALUES (1, 'Admin', 'admin@email.com', SHA2(CONCAT('1', 'admin123'), 256), 2);
 
ALTER TABLE usuario AUTO_INCREMENT = 2;


SELECT * FROM tipo_usuario;
SELECT * FROM usuario;
SELECT * FROM cliente;
SELECT * FROM veiculo;
SELECT * FROM vaga;
SELECT * FROM movimentacao;







