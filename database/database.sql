CREATE DATABASE IF NOT EXISTS ecommerce;
USE ecommerce;

-- 1. CLIENT
CREATE TABLE IF NOT EXISTS client(
    idCliente INT AUTO_INCREMENT PRIMARY KEY,
    Fname VARCHAR(10),
    Minit CHAR(3),
    Lname VARCHAR(20),
    CPF CHAR(11) NOT NULL,
    address VARCHAR(30),
    CONSTRAINT unique_cpf_client UNIQUE (CPF)
);

-- 2. PRODUCT
CREATE TABLE IF NOT EXISTS product(
    idProduct INT AUTO_INCREMENT PRIMARY KEY,
    Pname VARCHAR(50),
    classification_kids BOOL,
    category ENUM('Eletrônico','Vestimenta','Brinquedo','Alimentos','Móveis'),
    avaliação FLOAT,
    size VARCHAR(10)
);

-- 3. ORDERS
CREATE TABLE IF NOT EXISTS orders(
    idOrder INT AUTO_INCREMENT PRIMARY KEY,
    idOrderClient INT,
    orderStatus ENUM('Cancelado','Confirmado','Em processamento') DEFAULT 'Em processamento',
    orderDescription VARCHAR(255),
    sendValue FLOAT DEFAULT 10,
    paymentCash BOOL DEFAULT FALSE,
    CONSTRAINT fk_orders_client FOREIGN KEY (idOrderClient) REFERENCES client(idCliente)
);

-- 4. PAYMENTS
CREATE TABLE IF NOT EXISTS payments(
    idPayment INT AUTO_INCREMENT,
    idClient INT,
    idOrder INT,
    typePayment ENUM('Boleto', 'Cartão', 'Dois Cartões', 'Pix'),
    limitAvailable FLOAT,
    statusPayment ENUM('Sucesso', 'Pendente', 'Recusado') DEFAULT 'Pendente',
    PRIMARY KEY (idPayment, idClient),
    CONSTRAINT fk_payments_client FOREIGN KEY (idClient) REFERENCES client(idCliente),
    CONSTRAINT fk_payments_order FOREIGN KEY (idOrder) REFERENCES orders(idOrder)
);

-- 5. PRODUCT STORAGE (Estoque)
CREATE TABLE IF NOT EXISTS productStorage(
    idProdStorage INT AUTO_INCREMENT PRIMARY KEY,
    storageLocation VARCHAR(255),
    quantity INT DEFAULT 0
);

-- 6. SUPPLIER (Fornecedor)
CREATE TABLE IF NOT EXISTS supplier(
    idSupplier INT AUTO_INCREMENT PRIMARY KEY,
    SocialName VARCHAR(255) NOT NULL,
    CNPJ CHAR(15) NOT NULL,
    CONSTRAINT unique_supplier UNIQUE (CNPJ)
);

-- 7. SELLER (Vendedor/Terceiro)
CREATE TABLE IF NOT EXISTS seller(
    idSeller INT AUTO_INCREMENT PRIMARY KEY,
    SocialName VARCHAR(255) NOT NULL,
    AbsName VARCHAR(255),
    CNPJ CHAR(15),
    CPF CHAR(11),
    location VARCHAR(255),
    contact CHAR(11) NOT NULL,
    CONSTRAINT unique_cnpj_seller UNIQUE (CNPJ),
    CONSTRAINT unique_cpf_seller UNIQUE (CPF)
);

-- 8. STORAGE LOCATION (Relação Produto e Estoque)
CREATE TABLE IF NOT EXISTS storageLocation(
    idLproduct INT,
    idLstorage INT,
    location VARCHAR(255) NOT NULL,
    PRIMARY KEY (idLproduct, idLstorage),
    CONSTRAINT fk_storage_location_product FOREIGN KEY (idLproduct) REFERENCES product(idProduct),
    CONSTRAINT fk_storage_location_storage FOREIGN KEY (idLstorage) REFERENCES productStorage(idProdStorage)
);

-- 9. PRODUCT SELLER (Relação Vendedor e Produto)
CREATE TABLE IF NOT EXISTS productSeller(
    idSeller INT,
    idProduct INT,
    prodQuantity INT DEFAULT 1,
    PRIMARY KEY (idSeller, idProduct),
    CONSTRAINT fk_product_seller FOREIGN KEY(idSeller) REFERENCES seller(idSeller),
    CONSTRAINT fk_product_product FOREIGN KEY (idProduct) REFERENCES product(idProduct)
);