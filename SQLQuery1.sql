CREATE DATABASE parques;
USE parques;

CREATE TABLE clientes(
id INT PRIMARY KEY IDENTITY (1,1),
nome VARCHAR (255),
idade INT
);

SELECT * FROM clientes;

INSERT INTO  clientes(nome, idade)
VALUES ('Dinnifer', '18');

CREATE TABLE brinquedos(
id INT PRIMARY KEY IDENTITY (1,1),
nome VARCHAR (255),
altura_minima INT,
preco DECIMAL(20,0)
);

SELECT * FROM brinquedos;

INSERT INTO brinquedos (nome, altura_minima, preco)
VALUES ('Montanha russa', '140', '10'),
('Roda gigante', '100', '10'),
('Carrinho bate-bate', '110', '12'),
('Barco Viking', '130', '14'),
('Castelo do terror', '120', '13')

CREATE TABLE comidas(
id INT PRIMARY KEY IDENTITY (1,1),
nome VARCHAR (255),
preco DECIMAL (20,0)
);

SELECT * FROM comidas;

INSERT INTO comidas (nome,preco)
VALUES ('Pipoca', '6'),
('Algodao doce', '5'),
('Cachorro quente', '8'),
('Hambueguer', '12'),
('Refrigerante', '5'),
('Sorvete', '7')

CREATE TABLE funcionarios (
id INT PRIMARY KEY IDENTITY (1,1),
nome VARCHAR (255),
salario DECIMAL (20,0)
);

SELECT * FROM funcionarios;

INSERT INTO funcionarios(nome, salario)
VALUES ('Ana Paula', '2200'),
('Marcos Vinícius',  '2500'),
('Fernanda Lima', '2300'),
('João Pedro', '2100'),
('Luana Martins', '2400'),
('Rafael Oliveira', '2200'),
('Carla Souza', '2300'),
('Diego Almeida', '2600'),
('Bruna Ferreira', '2500'), 
('Eduardo Silva', '2100'),
('Tatiane Rocha', '2350')


CREATE TABLE cliente_brinquedo(
id INT PRIMARY KEY IDENTITY (1,1),
cliente_id INT,
brinquedo_id INT,
FOREIGN KEY (cliente_id) REFERENCES clientes (id),
FOREIGN KEY (brinquedo_id) REFERENCES brinquedos (id)
);


SELECT *FROM cliente_brinquedo;

CREATE TABLE cliente_comida(
id INT PRIMARY KEY IDENTITY (1,1),
cliente_id INT,
comida_id INT,
FOREIGN KEY (cliente_id) REFERENCES clientes (id),
FOREIGN KEY (comida_id) REFERENCES comidas (id)
);


SELECT *FROM cliente_comida;

CREATE TABLE funcionario_brinquedo(
id INT PRIMARY KEY IDENTITY (1,1),
funcionarios_id INT,
brinquedo_id INT,
FOREIGN KEY (funcionarios_id) REFERENCES funcionarios (id),
FOREIGN KEY (brinquedo_id) REFERENCES brinquedos (id)
);


SELECT *FROM funcionario_brinquedo;

CREATE TABLE funcionarios_comidas(
id INT PRIMARY KEY IDENTITY (1,1),
funcionario_id INT,
comida_id INT,
FOREIGN KEY (funcionario_id) REFERENCES funcionarios (id),
FOREIGN KEY (comida_id) REFERENCES comidas (id)
);


SELECT *FROM funcionarios_comidas;


