CREATE DATABASE IF NOT EXISTS station CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE station;

-- Colonnes deduites de StationDAO (INSERT INTO Station(nom,cptG,cptD) VALUES(?,?,?),
-- afficher() lit dans l'ordre ID,nom,cptG,pUtG,cptD,pUtD,qteG,qteD)
CREATE TABLE IF NOT EXISTS Station (
    ID   INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nom  VARCHAR(100) NOT NULL,
    cptG DOUBLE NOT NULL DEFAULT 0,
    pUtG DOUBLE NOT NULL DEFAULT 0,
    cptD DOUBLE NOT NULL DEFAULT 0,
    pUtD DOUBLE NOT NULL DEFAULT 0,
    qteG DOUBLE NOT NULL DEFAULT 0,
    qteD DOUBLE NOT NULL DEFAULT 0
) ENGINE=InnoDB;

-- Colonnes deduites de CommandeDAO (INSERT INTO Commande VALUES(?,?,?,?,?) : id,qteG,qteD,dateC,etat)
-- ETAT suit un cycle de vie : N=Nouvelle, NA=Non Approvisionnee (visible dans Corbeille), P=Prise en compte
CREATE TABLE IF NOT EXISTS Commande (
    id    VARCHAR(20) NOT NULL PRIMARY KEY,
    qteG  DOUBLE NOT NULL DEFAULT 0,
    qteD  DOUBLE NOT NULL DEFAULT 0,
    dateC VARCHAR(20),
    etat  VARCHAR(10)
) ENGINE=InnoDB;

-- Colonnes deduites de VenteDAO (INSERT INTO Vente VALUES(?,?,?,?,?) : id,station,qteGC,qteDC,date)
CREATE TABLE IF NOT EXISTS Vente (
    id      VARCHAR(20) NOT NULL PRIMARY KEY,
    station VARCHAR(100) NOT NULL,
    qteGC   DOUBLE NOT NULL DEFAULT 0,
    qteDC   DOUBLE NOT NULL DEFAULT 0,
    date    VARCHAR(20)
) ENGINE=InnoDB;

-- Donnee de demo
INSERT INTO Station (nom, cptG, pUtG, cptD, pUtD, qteG, qteD) VALUES
('Petion-Ville', 5000, 60, 3000, 40, 3000, 1200);
