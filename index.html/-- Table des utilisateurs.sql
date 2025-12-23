-- Table des utilisateurs
CREATE TABLE Utilisateurs (
    id_user INT PRIMARY KEY AUTO_INCREMENT,
    nom_complet VARCHAR(100),
    telephone VARCHAR(20) UNIQUE,
    code_pin_crypte VARCHAR(255),
    solde_interne DECIMAL(10,2) DEFAULT 0.00
);

-- Table des opérateurs et services
CREATE TABLE Services (
    id_service INT PRIMARY KEY AUTO_INCREMENT,
    nom_operateur ENUM('Orange', 'MTN', 'Moov', 'Wave'),
    type_service ENUM('Credit', 'Internet', 'Appel'),
    nom_forfait VARCHAR(50),
    prix INT,
    code_ussd_commande VARCHAR(50) -- Le code qui sera exécuté
);

-- Table des transactions
CREATE TABLE Transactions (
    id_trans INT PRIMARY KEY AUTO_INCREMENT,
    id_user INT,
    type_trans ENUM('Depot', 'Achat_Forfait', 'Transfert'),
    montant INT,
    numero_destinataire VARCHAR(20),
    statut ENUM('Succès', 'Echec', 'En cours'),
    date_transaction TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_user) REFERENCES Utilisateurs(id_user)
);