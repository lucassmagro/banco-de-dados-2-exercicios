-- 1) CLIENTES
CREATE TABLE clientes (
    cpf     CHAR(11)     PRIMARY KEY,
    nome    VARCHAR(100) NOT NULL,
    origem  VARCHAR(100),
    fone    VARCHAR(15)
);

-- 2) TIPOSQUARTOS
CREATE TABLE tiposquartos (
    codigo     INTEGER       PRIMARY KEY,
    descricao  VARCHAR(100)  NOT NULL,
    preco      INTEGER NOT NULL
);

-- 3) QUARTOS
CREATE TABLE quartos (
    numero    INTEGER  PRIMARY KEY,
    frigobar  VARCHAR(2)  NOT NULL,
    tipo      INTEGER  NOT NULL REFERENCES tiposquartos(codigo)
);

-- 4) HOSPEDES (ISA de Clientes)
CREATE TABLE hospedes (
    cpf           CHAR(11)     PRIMARY KEY REFERENCES clientes(cpf),
    motivo        VARCHAR(100),
    placaveiculo  VARCHAR(8),
    nroacomp      INTEGER      NOT NULL,
    dataent       DATE         NOT NULL,
    datasai       DATE,
    quarto        INTEGER      REFERENCES quartos(numero)
);

-- 5) CARDAPIOS (id fixo -> INTEGER, sem SERIAL)
CREATE TABLE cardapios (
    codigo     INTEGER       PRIMARY KEY,
    descricao  VARCHAR(100)  NOT NULL,
    preco      INTEGER  NOT NULL
);

-- 6) RESERVAS (PK composta: cliente + quarto + dataEnt)
CREATE TABLE reservas (
    cliente  CHAR(11) NOT NULL REFERENCES clientes(cpf),
    quarto   INTEGER  NOT NULL REFERENCES quartos(numero),
    dataent  DATE     NOT NULL,
    datasai  DATE,
    PRIMARY KEY (cliente, quarto, dataent)
);

-- 7) CONSUMO (id fixo -> INTEGER, sem SERIAL)
CREATE TABLE consumo (
    id             INTEGER  PRIMARY KEY,
    hospede        CHAR(11) NOT NULL REFERENCES hospedes(cpf),
    itemcardapio   INTEGER  NOT NULL REFERENCES cardapios(codigo),
    data           DATE     NOT NULL,
    qtde           INTEGER  NOT NULL
);

