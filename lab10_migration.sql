CREATE DATABASE IF NOT EXISTS universite_dev CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE IF NOT EXISTS universite_prod CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE universite_dev;

CREATE TABLE IF NOT EXISTS ETUDIANT (
    id_etudiant INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE IF NOT EXISTS COURS (
    id_cours INT AUTO_INCREMENT PRIMARY KEY,
    titre VARCHAR(100) NOT NULL,
    credits INT NOT NULL
);

CREATE TABLE IF NOT EXISTS INSCRIPTION (
    id_inscription INT AUTO_INCREMENT PRIMARY KEY,
    id_etudiant INT NOT NULL,
    id_cours INT NOT NULL,
    date_inscription DATE NOT NULL,
    FOREIGN KEY (id_etudiant) REFERENCES ETUDIANT(id_etudiant),
    FOREIGN KEY (id_cours) REFERENCES COURS(id_cours)
);

INSERT INTO ETUDIANT (nom, prenom, email) VALUES
('Alami', 'Youssef', 'youssef.alami@uca.ma'),
('Bennani', 'Sara', 'sara.bennani@uca.ma'),
('Idrissi', 'Karim', 'karim.idrissi@uca.ma');

INSERT INTO COURS (titre, credits) VALUES
('Bases de donnees', 4),
('Reseaux et Systemes', 3),
('Programmation Web', 4);

INSERT INTO INSCRIPTION (id_etudiant, id_cours, date_inscription) VALUES
(1, 1, '2024-11-10'),
(2, 2, '2025-02-15'),
(3, 3, '2025-03-01');

CREATE TABLE IF NOT EXISTS inscriptions_csv LIKE INSCRIPTION;
