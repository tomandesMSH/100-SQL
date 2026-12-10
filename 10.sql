CREATE TABLE Vylety (
    id INT PRIMARY KEY,
    nazev VARCHAR(100),
    datum DATE,
    poplatek DECIMAL(10, 2)
);

CREATE TABLE Zaci (
    id INT PRIMARY KEY,
    jmeno VARCHAR(50),
    prijmeni VARCHAR(50)
);

CREATE TABLE Prihlaseni (
    id INT PRIMARY KEY,
    vylety_id INT,
    zaci_id INT,
    zaplaceno BOOLEAN,
    FOREIGN KEY (vylety_id) REFERENCES Vylety(id),
    FOREIGN KEY (zaci_id) REFERENCES Zaci(id)
);