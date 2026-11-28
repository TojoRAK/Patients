CREATE DATABASE sante;

\c sante;

CREATE TABLE sexe(
    id SERIAL PRIMARY KEY,
    libelle VARCHAR(10)
);

CREATE TABLE patients (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    prenoms VARCHAR(100) NOT NULL,
    date_naissance DATE,
    lieu_naissance VARCHAR(100),
    sexe INT NOT NULL REFERENCES sexe(id),
    adresse VARCHAR(255),
    telephone VARCHAR(20),
    email VARCHAR(50),
    date_creation TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);