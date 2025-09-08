
-- Dump do banco de dados para o teste
DROP DATABASE IF EXISTS db_pedidos;
CREATE DATABASE db_pedidos CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE db_pedidos;

CREATE TABLE clientes (
  codigo INT PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(100) NOT NULL,
  cidade VARCHAR(100),
  uf CHAR(2)
);

CREATE TABLE produtos (
  codigo INT PRIMARY KEY AUTO_INCREMENT,
  descricao VARCHAR(100) NOT NULL,
  preco_venda DECIMAL(10,2) NOT NULL
);

CREATE TABLE pedidos (
  numero_pedido INT PRIMARY KEY AUTO_INCREMENT,
  data_emissao DATETIME NOT NULL,
  codigo_cliente INT NOT NULL,
  valor_total DECIMAL(10,2) NOT NULL,
  CONSTRAINT fk_pedidos_cliente FOREIGN KEY (codigo_cliente) REFERENCES clientes(codigo)
);

CREATE TABLE pedido_produtos (
  id INT PRIMARY KEY AUTO_INCREMENT,
  numero_pedido INT NOT NULL,
  codigo_produto INT NOT NULL,
  quantidade INT NOT NULL,
  valor_unitario DECIMAL(10,2) NOT NULL,
  valor_total DECIMAL(10,2) NOT NULL,
  CONSTRAINT fk_itens_pedido FOREIGN KEY (numero_pedido) REFERENCES pedidos(numero_pedido),
  CONSTRAINT fk_itens_prod FOREIGN KEY (codigo_produto) REFERENCES produtos(codigo)
);

-- Índices recomendados
CREATE INDEX idx_pedidos_cliente ON pedidos(codigo_cliente);
CREATE INDEX idx_itens_pedido ON pedido_produtos(numero_pedido);
CREATE INDEX idx_itens_produto ON pedido_produtos(codigo_produto);

-- Popular clientes
INSERT INTO clientes (nome, cidade, uf) VALUES
('Acme Ltda', 'São Paulo', 'SP'),
('Beta Commerce', 'Rio de Janeiro', 'RJ'),
('Casa Verde', 'Belo Horizonte', 'MG'),
('Delta Food', 'Curitiba', 'PR'),
('Eco Market', 'Porto Alegre', 'RS'),
('Fênix Store', 'Florianópolis', 'SC'),
('Gamma Tech', 'Campinas', 'SP'),
('Horizon SA', 'Salvador', 'BA'),
('Ita Norte', 'Belém', 'PA'),
('Jota Sul', 'Joinville', 'SC'),
('Koala Comex', 'Fortaleza', 'CE'),
('Lima Distrib', 'Recife', 'PE'),
('Manga e Cia', 'Manaus', 'AM'),
('NorteSul', 'Natal', 'RN'),
('Omega Prods', 'Goiânia', 'GO'),
('Prime Plus', 'Vitória', 'ES'),
('Quartz Ltda', 'Uberlândia', 'MG'),
('Raio Azul', 'Niterói', 'RJ'),
('Sigma Group', 'Londrina', 'PR'),
('Top One', 'Ribeirão Preto', 'SP'),
('Uni Trade', 'Santos', 'SP'),
('Vila Nova', 'Cuiabá', 'MT');

-- Popular produtos
INSERT INTO produtos (descricao, preco_venda) VALUES
('Teclado Mecânico MK1', 299.90),
('Mouse Óptico Pro', 129.50),
('Monitor 24'' IPS', 899.00),
('Headset Gamer X', 249.90),
('Notebook 15'' i5', 3999.00),
('Webcam HD', 199.00),
('Cadeira Ergonômica', 1199.00),
('SSD 500GB NVMe', 349.00),
('HD Externo 1TB', 289.00),
('Fonte 600W 80+', 399.00),
('Placa de Vídeo 8GB', 1899.00),
('Memória 16GB DDR4', 299.00),
('Hub USB 3.0', 89.90),
('Teclado Sem Fio', 159.00),
('Mousepad XL', 79.90),
('Switch 8 portas', 249.00),
('Roteador AC1200', 229.00),
('Impressora Laser', 899.00),
('Multifuncional Ink', 699.00),
('No-break 1200VA', 899.00),
('Cabo HDMI 2m', 29.90),
('Adaptador USB-C', 49.90);
