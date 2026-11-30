-- CREATE TABLE produkty (
--     id INT PRIMARY KEY,
--     nazev VARCHAR(255) NOT NULL,
-- -- klice
--     id_cena INT,
--     FOREIGN KEY (id_cena) REFERENCES ceny(id),
--     id_zakaznika INT,
--     FOREIGN KEY (id_zakaznika) REFERENCES zakaznici(id)
-- );

-- CREATE TABLE zakaznici (
--     id INT PRIMARY KEY,
--     jmeno VARCHAR(255) NOT NULL
-- );

-- CREATE TABLE prodeje (
--     id INT PRIMARY KEY,
--     datum_prodeje DATE NOT NULL,
-- -- klice
--     produkt_id INT NOT NULL,
--     FOREIGN KEY (produkt_id) REFERENCES produkty(id),
--     zakaznik_id INT NOT NULL,
--     FOREIGN KEY (zakaznik_id) REFERENCES zakaznici(id)
-- );

-- CREATE TABLE polozky_prodeje (
--     id INT PRIMARY KEY,
--     prodej_id INT NOT NULL,
--     produkt_id INT NOT NULL,
--     mnozstvi INT NOT NULL,
--     cena INT NOT NULL,
--     FOREIGN KEY (cena_id) REFERENCES ceny(id),
--     FOREIGN KEY (prodej_id) REFERENCES prodeje(id),
--     FOREIGN KEY (produkt_id) REFERENCES produkty(id)
-- );

-- CREATE TABLE ceny (
--     id INT PRIMARY KEY,
--     zavedeno DATE NOT NULL,
--     produkt_id INT NOT NULL,
--     cena DECIMAL(10, 2) NOT NULL,
--     datum_zmeny DATE NOT NULL,
--     FOREIGN KEY (produkt_id) REFERENCES produkty(id)
-- );


CREATE TABLE prijemce (
    id INT PRIMARY KEY,
    uzivatelske_jmeno VARCHAR(255) NOT NULL
);

CREATE TABLE odesilatel (
    id INT PRIMARY KEY,
    uzivatelske_jmeno VARCHAR(255) NOT NULL
);

CREATE TABLE zpravy (
    id INT PRIMARY KEY,
    odesilatel_id INT NOT NULL,
    prijemce_id INT NOT NULL,
    obsah TEXT NOT NULL,
    datum_zpravy DATETIME NOT NULL,
    FOREIGN KEY (odesilatel_id) REFERENCES odesilatel(id),
    FOREIGN KEY (prijemce_id) REFERENCES prijemce(id)
);

CREATE TABLE prilohy (
    id INT PRIMARY KEY,
    zprava_id INT NOT NULL,
    nazev_souboru VARCHAR(255) NOT NULL,
    obsah_prilohy VARCHAR(255) NOT NULL,
    FOREIGN KEY (zprava_id) REFERENCES zpravy(id)
);