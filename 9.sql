CREATE TABLE tituly (
    id INT PRIMARY KEY,
    nazev VARCHAR(255) NOT NULL,
    autor VARCHAR(255) NOT NULL
);

CREATE TABLE ctenari (
    id INT PRIMARY KEY,
    jmeno VARCHAR(255) NOT NULL
);

CREATE TABLE exemplare (
    id INT PRIMARY KEY,
    titul_id INT NOT NULL,
    inventarni_cislo VARCHAR(50) NOT NULL,
    FOREIGN KEY (titul_id) REFERENCES tituly(id)
);

CREATE TABLE vypujcky (
    id INT PRIMARY KEY,
    exemplar_id INT NOT NULL,
    ctenar_id INT NOT NULL,
    datum_vypujceni DATE NOT NULL,
    datum_vraceni_planovane DATE NOT NULL,
    datum_vraceni_skutecne DATE,
    FOREIGN KEY (exemplar_id) REFERENCES exemplare(id),
    FOREIGN KEY (ctenar_id) REFERENCES ctenari(id)
);

CREATE TABLE rezervace (
    id INT PRIMARY KEY,
    titul_id INT NOT NULL,
    ctenar_id INT NOT NULL,
    datum_rezervace DATE NOT NULL,
    FOREIGN KEY (titul_id) REFERENCES tituly(id),
    FOREIGN KEY (ctenar_id) REFERENCES ctenari(id)
);

-------------------------------------------------------------------

INSERT INTO tituly (id, nazev, autor) VALUES
(1, "Babicka", "Bozena Nemcova"),
(2, "Harry Potter a Kamen mudrcu", "J.K. Rowling");

INSERT INTO ctenari (id, jmeno) VALUES
(1, "Jana Novakova"),
(2, "Petr Svoboda");

INSERT INTO exemplare (id, titul_id, inventarni_cislo) VALUES
(1, 1, "INV-001"),
(2, 2, "INV-002"),
(3, 2, "INV-003");

INSERT INTO vypujcky (id, exemplar_id, ctenar_id, datum_vypujceni, datum_vraceni_planovane, datum_vraceni_skutecne) VALUES
(1, 1, 1, '2026-10-01', '2026-10-15', '2026-10-14'),
(2, 2, 2, '2026-11-01', '2026-11-15', NULL),
(3, 3, 1, '2026-10-20', '2026-11-03', NULL);

INSERT INTO rezervace (id, titul_id, ctenar_id, datum_rezervace) VALUES
(1, 2, 1, '2026-11-20');