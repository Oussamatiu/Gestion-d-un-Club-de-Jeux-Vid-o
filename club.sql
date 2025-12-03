CREATE DATABASE club;
use club;
CREATE TABLE Membre(
    id int PRIMARY KEY,
    peseudo CHAR(50),
    date_inscription DATE
);

create Table Jeu(
    id int not null PRIMARY KEY,
    titre CHAR(50),
    studio_develloppemet CHAR(50),
    annee_sortie DATE,
    genre char(20),
    multijoueur boolean
);
ALTER TABLE Jeu
 MODIFY annee_sortie SMALLINT;
CREATE TABLE Emprunter(
    id int PRIMARY KEY AUTO_INCREMENT,
    date_emprunt date,
    date_router date,
    id_Member int,
    id_Jeu int,
    Foreign Key (id_Member) REFERENCES Membre(id),
    Foreign Key (id_Jeu) REFERENCES Jeu(id)
);
CREATE TABLE Abonnement(
    id INT NOT NULL PRIMARY KEY,
    type VARCHAR(30),
    date_debut DATE,
    date_fin DATE
);
ALTER TABLE Abonnement
 MODIFY type ENUM('mensuel','anneul');
SELECT * FROM Abonnement;

ALTER TABLE Abonnement
  ADD Foreign Key (id_Membre) REFERENCES Membre(id);

CREATE TABLE Tournoi (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom_tournoi CHAR(50),
    date_tournoi DATE,
    recompenses VARCHAR(50)
);
SELECT * FROM Tournoi;

CREATE TABLE Participer(
    id int PRIMARY KEY AUTO_INCREMENT,
    score int,
    classement int,
    id_Member int,
    id_Tournoi int,
    Foreign Key (id_Member) REFERENCES Membre(id),
    Foreign Key (id_Tournoi) REFERENCES Tournoi(id)
);
DROP TABLE Participer;


ALTER TABLE Membre 
  ADD id_Abonnement int,
  ADD Foreign Key (id_Abonnement) REFERENCES Abonnement(id);
ALTER TABLE Membre 
  ADD email VARCHAR(200) UNIQUE;

ALTER TABLE Abonnement
 MODIFY id int AUTO_INCREMENT;
ALTER TABLE Tournoi 
   ADD id_Jeu int,
   ADD Foreign Key (id_Jeu) REFERENCES Jeu(id);
INSERT INTO Emprunter (date_emprunt , date_router , id_Member , id_Jeu) VALUES (NOW() , '2026-06-08' , 1 , 1);

SELECT * FROM Jeu;
SELECT * FROM Emprunter;
SELECT * FROM Membre;


ALTER TABLE Membre 
   MODIFY id int AUTO_INCREMENT;
INSERT INTO  Membre (peseudo , email , date_inscription) VALUES ('ali','oussama@gmail.com','07-06-2000');
SELECT * FROM Membre;
INSERT INTO  Membre (peseudo , email , date_inscription) VALUES ('ali','ali@gmail.com','2000-05-05');

INSERT INTO Tournoi (nom_tournoi , date_tournoi , recompenses) VALUES ('fighters', NOW(), '1000dh'),
('players', NOW(), '1500dh');
SELECT * FROM Tournoi;
INSERT INTO Jeu (titre , studio_develloppemet , annee_sortie ,genre , multijoueur) VALUES ('valorent', 'buildGames' , 2000 , 'fight' , true) , ( 'magicT' ,'buildGames' , 2009 , 'action' , FALSE);
SELECT * FROM Abonnement;
INSERT INTO Abonnement (type , date_debut ,date_fin) VALUES ('mensuel', NOW() , '2026-06-09' , 1);

SELECT * FROM Tournoi WHERE nom_tournoi = 'fighters';