
CREATE TABLE medecin(
    id SERIAL PRIMARY KEY,
    nom VARCHAR(50),
    prenoms VARCHAR(50),
    sexe INT NOT NULL REFERENCES sexe(id),
    adresse VARCHAR(255),
    telephone VARCHAR(20),
    email VARCHAR(50),
    date_creation TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE type_medicament(
    id SERIAL PRIMARY KEY,
    libelle VARCHAR(50)
);

CREATE TABLE medicament(
    id SERIAL PRIMARY KEY,
    nom VARCHAR(50),
    quantite DOUBLE PRECISION,
    type_medicament_id INT REFERENCES type_medicament(id)
);

CREATE TABLE etablissement(
    id SERIAL PRIMARY KEY,
    nom VARCHAR(50),
    lieu VARCHAR(50)
);


CREATE TABLE consultation(
    id SERIAL PRIMARY KEY,
    date_consultation DATE,
    etablissement_id INT REFERENCES etablissement(id),
    medecin_id INT REFERENCES medecin(id),
    patient_id INT REFERENCES patients(id)
);

CREATE TABLE consultation_detail(
    id SERIAL PRIMARY KEY,
    consultation_id INT NOT NULL REFERENCES consultation(id),
    parametre VARCHAR(50) NOT NULL,
    valeur DOUBLE PRECISION
);

CREATE TABLE ordonnance(
    id SERIAL PRIMARY KEY,
    consultation_id INT REFERENCES consultation(id)
);

CREATE TABLE ordonnance_details(
    id SERIAL PRIMARY KEY,
    ordonnance INT REFERENCES ordonnance(id),
    medicament INT REFERENCES medicament(id),
    posologie TEXT
);
