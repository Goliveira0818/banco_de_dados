CREATE DATABASE Loja_T1;
	
USE Loja_T;

CREATE TABLE Cliente(
	ID_Cliente INT IDENTITY(1, 1) PRIMARY KEY,
	Nome				NVARCHAR(255)				NOT NULL,
);

SELECT * FROM Cliente;

CREATE TABLE Produto(
	ID_Produto INT IDENTITY(1, 1) PRIMARY KEY,
	Nome				NVARCHAR(100)		UNIQUE		NOT NULL,
	Preco				DECIMAL(6, 2)				    NOT NULL,
);

SELECT * FROM Produto;

--padrão de nomenclatura - snake com 
CREATE TABLE Pedido(
	ID_Pedido INT IDENTITY(1, 1) PRIMARY KEY,
	Data_Horario		DATETIME2		NOT NULL,
	ID_Cliente			INT				NOT NULL,
	ID_Produto			INT				NOT NULL,

	FOREIGN KEY(ID_Cliente) REFERENCES Cliente (ID_Cliente),
	FOREIGN KEY(ID_Produto) REFERENCES Produto (ID_Produto),
);

/*ALTER TABLE Pedido
ALTER COLUMN Data_Horario DATETIME2 NOT NULL;*/