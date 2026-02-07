USE ecommerce;

-- 1. Recuperação simples: Quantos clientes temos cadastrados?
SELECT COUNT(*) as Total_Clientes FROM client;

-- 2. Filtro e Ordenação: Lista de produtos da categoria 'Eletrônico' com avaliação > 4, ordenados pela maior nota
SELECT Pname, avaliação, category 
FROM product 
WHERE category = 'Eletrônico' AND avaliação >= 4
ORDER BY avaliação DESC;

-- 3. Atributo Derivado e Join: Qual o valor total gasto por cada cliente em frete?
-- (Agrupa por cliente e soma os valores de envio)
SELECT 
    c.Fname, 
    c.Lname, 
    COUNT(o.idOrder) as Numero_de_Pedidos,
    SUM(o.sendValue) as Total_Frete
FROM client c
INNER JOIN orders o ON c.idCliente = o.idOrderClient
GROUP BY c.idCliente
ORDER BY Total_Frete DESC;

-- 4. Join Complexo (3 tabelas): Relação de Produtos, seus estoques e locais
SELECT 
    p.Pname as Produto, 
    ps.quantity as Quantidade_Total, 
    sl.location as Posicao_Exata
FROM product p
INNER JOIN storageLocation sl ON p.idProduct = sl.idLproduct
INNER JOIN productStorage ps ON sl.idLstorage = ps.idProdStorage
WHERE ps.quantity > 100;

-- 5. Filtro de Grupo (HAVING): Quais vendedores possuem mais de 1 produto cadastrado com estoque > 5?
SELECT 
    s.SocialName, 
    COUNT(ps.idProduct) as Variedade_Produtos
FROM seller s
JOIN productSeller ps ON s.idSeller = ps.idSeller
WHERE ps.prodQuantity > 5
GROUP BY s.idSeller
HAVING Variedade_Produtos >= 1;

-- 6. Query de Negócio: Status dos pagamentos por cliente e tipo de pagamento
SELECT 
    c.Fname, 
    o.idOrder, 
    pay.typePayment, 
    pay.statusPayment
FROM client c
JOIN orders o ON c.idCliente = o.idOrderClient
JOIN payments pay ON o.idOrder = pay.idOrder;