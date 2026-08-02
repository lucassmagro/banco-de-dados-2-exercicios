create table Clientes (
    CPF int unique primary key,
    nome varchar(100),
    origem varchar(50),
    fone varchar(8)
);

create table Hospedes (
    CPF int unique primary key,
    motivo varchar(50),
    placaVeiculo varchar(50),
    nroAcomp smallint,
    dataEnt date,
    dataSai date,
    quarto smallint,
    FOREIGN KEY (CPF) references Clientes,
    foreign key (quarto) references Quartos
);

create table TiposQuartos (
    codigo smallserial unique primary key,
    descricao varchar(50),
    preco int
);

create table Quartos (
    numero smallint unique primary key,
    frigobar char,
    tipo smallint,
    foreign key (tipo) references TiposQuartos
);

create table Reservas (
    cliente int unique,
    quarto smallint unique,
    dataEnt date,
    dataSai date,
    primary key (quarto, dataEnt),
    foreign key (cliente) references Clientes,
    foreign key (quarto) references Quartos
);

create table Cardapios (
    codigo smallint unique primary key,
    descricao varchar(50),
    preco int
);

create TABLE Consumo (
    ID serial unique primary key,
    hospede int unique,
    itemCardapio smallint unique,
    data date,
    qtde smallint,
    foreign key (hospede) references Hospedes,
    foreign key (itemCardapio) references Cardapios
);