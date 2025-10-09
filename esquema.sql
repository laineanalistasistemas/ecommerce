-- Script SQL para criação do esquema lógico do e-commerce

CREATE TABLE Cliente (
    id_cliente SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    tipo_cliente VARCHAR(2) NOT NULL CHECK (tipo_cliente IN ('PF', 'PJ')),
    cpf VARCHAR(14),
    cnpj VARCHAR(18),
    data_cadastro DATE NOT NULL,
    CONSTRAINT chk_cliente_pf_pj CHECK (
        (tipo_cliente = 'PF' AND cpf IS NOT NULL AND cnpj IS NULL) OR
        (tipo_cliente = 'PJ' AND cnpj IS NOT NULL AND cpf IS NULL)
    )
);

CREATE TABLE Fornecedor (
    id_fornecedor SERIAL PRIMARY KEY,
    nome_fornecedor VARCHAR(100) NOT NULL,
    contato VARCHAR(100)
);

CREATE TABLE Produto (
    id_produto SERIAL PRIMARY KEY,
    nome_produto VARCHAR(100) NOT NULL,
    descricao TEXT,
    preco NUMERIC(10,2) NOT NULL,
    categoria VARCHAR(50)
);

CREATE TABLE Estoque (
    id_estoque SERIAL PRIMARY KEY,
    id_produto INTEGER NOT NULL REFERENCES Produto(id_produto),
    id_fornecedor INTEGER NOT NULL REFERENCES Fornecedor(id_fornecedor),
    quantidade INTEGER NOT NULL
);

CREATE TABLE Pedido (
    id_pedido SERIAL PRIMARY KEY,
    id_cliente INTEGER NOT NULL REFERENCES Cliente(id_cliente),
    data_pedido DATE NOT NULL,
    status_pedido VARCHAR(20) NOT NULL,
    valor_total NUMERIC(10,2) NOT NULL
);

CREATE TABLE Pagamento (
    id_pagamento SERIAL PRIMARY KEY,
    id_cliente INTEGER NOT NULL REFERENCES Cliente(id_cliente),
    tipo_pagamento VARCHAR(20) NOT NULL,
    dados_pagamento VARCHAR(100),
    ativo BOOLEAN DEFAULT TRUE
);

CREATE TABLE Entrega (
    id_entrega SERIAL PRIMARY KEY,
    id_pedido INTEGER NOT NULL REFERENCES Pedido(id_pedido),
    status_entrega VARCHAR(20) NOT NULL,
    codigo_rastreio VARCHAR(50),
    data_envio DATE,
    data_entrega DATE
);
