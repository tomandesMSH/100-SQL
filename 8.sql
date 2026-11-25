CREATE TABLE vyrobce (
    id INT PRIMARY KEY,
    nazev VARCHAR(255) NOT NULL
);

CREATE TABLE kategorie (
    id INT PRIMARY KEY,
    nazev VARCHAR(255) NOT NULL
);

CREATE TABLE spotrebic (
    id INT PRIMARY KEY,
    nazev VARCHAR(255) NOT NULL,
    vyrobce_id INT NOT NULL,
    kategorie_id INT NOT NULL,
    cena DECIMAL(10, 2) NOT NULL,
    prikon DECIMAL(10, 2) NOT NULL,
    zarucni_doba INT NOT NULL,
    FOREIGN KEY (vyrobce_id) REFERENCES vyrobce(id),
    FOREIGN KEY (kategorie_id) REFERENCES kategorie(id)
);

INSERT INTO vyrobce (id, nazev) VALUES
(1, "Bosch"),
(2, "Samsung"),
(3, "Electrolux");

INSERT INTO kategorie (id, nazev) VALUES
(1, "Lednice"),
(2, "Pracka"),
(3, "Vysavac");

INSERT INTO spotrebic (id, nazev, vyrobce_id, kategorie_id, cena, prikon, zarucni_doba) VALUES
(1, "Turbomys", 1, 1, 15990.00, 120, 24),
(2, "BioEko profi", 2, 2, 11490.00, 2100, 24),
(3, "nevim </3", 3, 3, 3290.00, 700, 12);