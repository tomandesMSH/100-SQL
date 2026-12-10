CREATE TABLE PCkomponenty (
    id INT PRIMARY KEY,
    NazevSestavy VARCHAR(100),
    Procesor VARCHAR(100),
    VyrobceProcesoru VARCHAR(100),
    PocetJader INT,
    GrafickaKarta VARCHAR(100),
    VyrobceGrafiky VARCHAR(100),
    RAM VARCHAR(50),
    KapacitaSSD VARCHAR(50),
    CenaSSD DECIMAL(10, 2)
)

CREATE TABLE Procesory (
    id INT PRIMARY KEY,
    NazevProcesoru VARCHAR(100),
    VyrobceProcesoru VARCHAR(100),
    PocetJader INT
);

CREATE TABLE GrafickeKarty (
    id INT PRIMARY KEY,
    NazevGrafickeKarty VARCHAR(100),
    VyrobceGrafiky VARCHAR(100)
);

CREATE TABLE RAM (
    id INT PRIMARY KEY,
    NazevRAM VARCHAR(50),
    KapacitaRAM VARCHAR(50)
);

CREATE TABLE SSD (
    id INT PRIMARY KEY,
    NazevSSD VARCHAR(50),
    KapacitaSSD VARCHAR(50),
    CenaSSD DECIMAL(10, 2)
);

CREATE TABLE Sestavy (
    id INT PRIMARY KEY,
    NazevSestavy VARCHAR(100),
    Procesor_id INT,
    GrafickaKarta_id INT,
    RAM_id INT,
    SSD_id INT,
    FOREIGN KEY (Procesor_id) REFERENCES Procesory(id),
    FOREIGN KEY (GrafickaKarta_id) REFERENCES GrafickeKarty(id),
    FOREIGN KEY (RAM_id) REFERENCES RAM(id),
    FOREIGN KEY (SSD_id) REFERENCES SSD(id)
);

CREATE TABLE SestavyKomponenty (
    id INT PRIMARY KEY,
    Sestavy_id INT,
    Komponenty_id INT,
    FOREIGN KEY (Sestavy_id) REFERENCES Sestavy(id),
    FOREIGN KEY (Komponenty_id) REFERENCES PCkomponenty(id)
);
