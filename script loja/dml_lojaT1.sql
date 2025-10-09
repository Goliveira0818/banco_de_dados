USE Loja_T1;

INSERT INTO Cliente(Nome)
VALUES
('Luis'),
('Mayara'),
('Gustavo'),
('Matheus');

SELECT Nome FROM Cliente;

INSERT INTO Produto(Nome, Preco)
VALUES
('Teclado', 150.00),
('Mouse', 90.00),
('Monitor', 400.00),
('Impressora', 600.00),
('Headset', 300.00);

SELECT Nome FROM Produto;

INSERT INTO Pedido(ID_Produto, ID_Cliente, Data_Horario)
VALUES
(1, 1, '2025/10/07 13:18:00'),--Luis comprou o teclado
(2, 2, '2025/10/06 22:59:59'),--Mayara comprou o mouse
(3, 3, '2025/11/10 06:30:00'),--Gustavo comprou o monitor
(5, 1, '2025/10/07 13:18:00');--Luis comprou o hedset
--Matheus foi o unico que não fez um pedido
--E a impressora foi o unico produto que não foi comprado

SELECT * FROM Pedido;