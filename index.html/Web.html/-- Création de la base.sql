-- Création de la base
CREATE DATABASE IF NOT EXISTS super_app_pay;
USE super_app_pay;

-- Table des utilisateurs avec solde initial
CREATE TABLE Utilisateurs (
    id_user INT PRIMARY KEY AUTO_INCREMENT,
    nom_complet VARCHAR(100),
    telephone VARCHAR(20) UNIQUE,
    code_pin_crypte VARCHAR(255),
    solde_interne DECIMAL(10,2) DEFAULT 25450.00
);

-- Table des transactions
CREATE TABLE Transactions (
    id_trans INT PRIMARY KEY AUTO_INCREMENT,
    id_user INT,
    type_trans VARCHAR(50),
    operateur VARCHAR(50),
    montant INT,
    numero_destinataire VARCHAR(20),
    statut VARCHAR(20),
    date_transaction TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_user) REFERENCES Utilisateurs(id_user)
);

-- Insertion d'un compte de test (Code PIN: 1234)
INSERT INTO Utilisateurs (nom_complet, telephone, code_pin_crypte, solde_interne) 
VALUES ('Jean Dupont', '0707070707', '1234', 25450.00);