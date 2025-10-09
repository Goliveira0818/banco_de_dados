USE Loja_T1;

--TRAGA O NOME DO CLIENTE, O PREÇO DO PRODUTO E A DATA DO PEDIDO
SELECT
    FORMAT(Data_Horario, 'dd-MM-yyyy') AS DataHorario,
	C.Nome AS NomeCliente,
	P.Nome AS NomeProduto,
	P.Preco
FROM Pedido PD
INNER JOIN Cliente C ON PD.ID_Cliente = C.ID_Cliente
INNER JOIN Produto P ON PD.ID_Produto = P.ID_Produto

SELECT * FROM Pedido;

--Traga todos os nomes dos usuários contendo ou não pedido
--Depois do FROM é a tabela ESQUERDA(LEFT)
SELECT 
C.Nome,
P.ID_Pedido
FROM Cliente C
LEFT JOIN Pedido P ON C.ID_Cliente = P.ID_Cliente;

--EXIBA SOMENTE CLIENTES QUE NÃO FIZERAM PEDIDO
--DICA: PRECISA VERIFICAR SE NULL A COLUNA ID_PEDIDO
SELECT
C.Nome,
PD.ID_Pedido
FROM Cliente C
LEFT JOIN Pedido PD ON C.ID_Cliente = PD.ID_Cliente
WHERE MONTH(PD.Data_Horario) !=4;
PD.ID_Pedido IS NULL;