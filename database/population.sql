USE ecommerce;

-- 1. CLIENTES (20)
INSERT INTO client (Fname, Minit, Lname, CPF, address) VALUES
('Ana', 'J', 'Silva', '10110110111', 'Rua A, 1'), ('Bruno', 'M', 'Souza', '20220220222', 'Rua B, 2'),
('Carla', 'K', 'Luz', '30330330333', 'Rua C, 3'), ('Daniel', 'P', 'Rios', '40440440444', 'Rua D, 4'),
('Erick', 'V', 'Moraes', '50550550555', 'Rua E, 5'), ('Fernanda', 'L', 'Costa', '60660660666', 'Rua F, 6'),
('Gabriel', 'H', 'Nunes', '70770770777', 'Rua G, 7'), ('Helena', 'S', 'Lima', '80880880888', 'Rua H, 8'),
('Igor', 'F', 'Rocha', '90990990999', 'Rua I, 9'), ('Julia', 'D', 'Alves', '11122233344', 'Rua J, 10'),
('Kevin', 'G', 'Batista', '22233344455', 'Rua K, 11'), ('Larissa', 'N', 'Pinto', '33344455566', 'Rua L, 12'),
('Marcos', 'O', 'Gomes', '44455566677', 'Rua M, 13'), ('Nair', 'T', 'Vieira', '55566677788', 'Rua N, 14'),
('Otavio', 'R', 'Duarte', '66677788899', 'Rua O, 15'), ('Paula', 'E', 'Melo', '77788899900', 'Rua P, 16'),
('Queiroz', 'W', 'Santos', '88899900011', 'Rua Q, 17'), ('Rosa', 'Q', 'Xavier', '99900011122', 'Rua R, 18'),
('Sérgio', 'A', 'Barbosa', '00011122233', 'Rua S, 19'), ('Tais', 'Y', 'Teixeira', '12112112112', 'Rua T, 20');

-- 2. PRODUTOS (20)
INSERT INTO product (Pname, classification_kids, category, avaliação, size) VALUES
('Mouse BT', 0, 'Eletrônico', 4, null), ('Teclado M', 0, 'Eletrônico', 5, null),
('Camisa Polo', 0, 'Vestimenta', 3, 'M'), ('Calça Jeans', 0, 'Vestimenta', 4, '42'),
('Boneca Art', 1, 'Brinquedo', 5, null), ('Carrinho RC', 1, 'Brinquedo', 4, null),
('Arroz 5kg', 0, 'Alimentos', 5, null), ('Feijão 1kg', 0, 'Alimentos', 4, null),
('Mesa Jantar', 0, 'Móveis', 3, '1.5m'), ('Cadeira Esc', 0, 'Móveis', 4, null),
('Monitor 24', 0, 'Eletrônico', 5, null), ('Headset G', 0, 'Eletrônico', 4, null),
('Blusa Frio', 0, 'Vestimenta', 5, 'G'), ('Shorts Lul', 0, 'Vestimenta', 4, 'P'),
('Puzzle 1000', 1, 'Brinquedo', 5, null), ('Pelúcia Urso', 1, 'Brinquedo', 4, null),
('Café Gourmet', 0, 'Alimentos', 5, '500g'), ('Chocolate 70', 0, 'Alimentos', 4, null),
('Estante Liv', 0, 'Móveis', 3, '2m'), ('Cama Box', 0, 'Móveis', 5, 'Casal');

-- 3. PEDIDOS (20) - Distribuídos entre os clientes 1 a 20
INSERT INTO orders (idOrderClient, orderStatus, orderDescription, sendValue, paymentCash) VALUES
(1, 'Confirmado', 'Ref 01', 10, 0), (2, 'Confirmado', 'Ref 02', 12, 0), (3, 'Em processamento', 'Ref 03', 15, 1),
(4, 'Confirmado', 'Ref 04', 10, 0), (5, 'Cancelado', 'Ref 05', 0, 0), (6, 'Confirmado', 'Ref 06', 20, 0),
(7, 'Confirmado', 'Ref 07', 10, 1), (8, 'Em processamento', 'Ref 08', 18, 0), (9, 'Confirmado', 'Ref 09', 10, 0),
(10, 'Confirmado', 'Ref 10', 14, 0), (1, 'Confirmado', 'Ref 11', 10, 1), (2, 'Cancelado', 'Ref 12', 0, 0),
(13, 'Confirmado', 'Ref 13', 10, 0), (14, 'Confirmado', 'Ref 14', 25, 0), (15, 'Em processamento', 'Ref 15', 10, 1),
(16, 'Confirmado', 'Ref 16', 10, 0), (17, 'Confirmado', 'Ref 17', 30, 0), (18, 'Confirmado', 'Ref 18', 10, 0),
(19, 'Confirmado', 'Ref 19', 12, 1), (20, 'Confirmado', 'Ref 20', 10, 0);

-- 4. PAGAMENTOS (20)
-- Mapeando 1 para 1 com pedidos para teste inicial
INSERT INTO payments (idClient, idOrder, typePayment, limitAvailable, statusPayment) 
SELECT idOrderClient, idOrder, 'Cartão', 1000, 'Sucesso' FROM orders;

-- 5. ESTOQUE (20 locais/setores)
INSERT INTO productStorage (storageLocation, quantity) VALUES
('Setor A1', 100), ('Setor A2', 200), ('Setor B1', 150), ('Setor B2', 300), ('Setor C1', 100),
('Setor C2', 200), ('Setor D1', 150), ('Setor D2', 300), ('Setor E1', 100), ('Setor E2', 200),
('Setor F1', 150), ('Setor F2', 300), ('Setor G1', 100), ('Setor G2', 200), ('Setor H1', 150),
('Setor H2', 300), ('Setor I1', 100), ('Setor I2', 200), ('Setor J1', 150), ('Setor J2', 300);

-- 6. FORNECEDORES (20)
INSERT INTO supplier (SocialName, CNPJ) VALUES
('Forn 1', '10000000000001'), ('Forn 2', '20000000000002'), ('Forn 3', '30000000000003'), ('Forn 4', '40000000000004'),
('Forn 5', '50000000000005'), ('Forn 6', '60000000000006'), ('Forn 7', '70000000000007'), ('Forn 8', '80000000000008'),
('Forn 9', '90000000000009'), ('Forn 10', '10101010101010'), ('Forn 11', '11111111111111'), ('Forn 12', '12121212121212'),
('Forn 13', '13131313131313'), ('Forn 14', '14141414141414'), ('Forn 15', '15151515151515'), ('Forn 16', '16161616161616'),
('Forn 17', '17171717171717'), ('Forn 18', '18181818181818'), ('Forn 19', '19191919191919'), ('Forn 20', '20202020202020');

-- 7. VENDEDORES (20)
INSERT INTO seller (SocialName, AbsName, CNPJ, CPF, location, contact) VALUES
('Vend 1', 'Loja 1', '00000000000001', null, 'SP', '11911111111'),
('Vend 2', 'Loja 2', null, '111111111', 'RJ', '21922222222'),
-- ... gerando variados para atingir 20
('Vend 3', 'Loja 3', '00000000000003', null, 'MG', '31933333333'),
('Vend 4', 'Loja 4', null, '444444444', 'SC', '48944444444'),
('Vend 5', 'Loja 5', '00000000000005', null, 'PR', '41955555555'),
('Vend 6', 'Loja 6', null, '666666666', 'RS', '51966666666'),
('Vend 7', 'Loja 7', '00000000000007', null, 'BA', '71977777777'),
('Vend 8', 'Loja 8', null, '888888888', 'PE', '81988888888'),
('Vend 9', 'Loja 9', '00000000000009', null, 'CE', '85999999999'),
('Vend 10', 'Loja 10', null, '101010101', 'AM', '92910101010'),
('Vend 11', 'Loja 11', '11000000000011', null, 'GO', '62911111111'),
('Vend 12', 'Loja 12', null, '121212121', 'MT', '65912121212'),
('Vend 13', 'Loja 13', '13000000000013', null, 'MS', '67913131313'),
('Vend 14', 'Loja 14', null, '141414141', 'PA', '91914141414'),
('Vend 15', 'Loja 15', '15000000000015', null, 'ES', '27915151515'),
('Vend 16', 'Loja 16', null, '161616161', 'AL', '82916161616'),
('Vend 17', 'Loja 17', '17000000000017', null, 'RN', '84917171717'),
('Vend 18', 'Loja 18', null, '181818181', 'PB', '83918181818'),
('Vend 19', 'Loja 19', '19000000000019', null, 'SE', '79919191919'),
('Vend 20', 'Loja 20', null, '202020202', 'TO', '63920202020');

-- 8. LOCALIZAÇÃO NO ESTOQUE (Relação Produto x Storage - 20)
INSERT INTO storageLocation (idLproduct, idLstorage, location)
SELECT idProduct, idProduct, CONCAT('Prateleira ', idProduct) FROM product;

-- 9. PRODUTO POR VENDEDOR (Relação Seller x Product - 20)
INSERT INTO productSeller (idSeller, idProduct, prodQuantity)
SELECT idSeller, idSeller, 10 FROM seller;