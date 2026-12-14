DROP DATABASE IF EXISTS `Goved`;
CREATE DATABASE IF NOT EXISTS `Goved`;
USE `Goved`;

-- 1. Tabela za evidenco živali
CREATE TABLE if NOT EXISTS Govedo (
    id_goveda INT PRIMARY KEY AUTO_INCREMENT,
    usna_stevilka VARCHAR(20) UNIQUE NOT NULL,
    ime VARCHAR(50),
    pasma VARCHAR(50) NOT NULL,
    spol ENUM('M', 'Ž') NOT NULL,
    datum_rojstva DATE NOT NULL,
    status ENUM('Molzna', 'Prodana', 'Poginula', 'Zakol') NOT NULL DEFAULT 'Molzna'
)ENGINE=InnoDB DEFAULT CHARSET=utf16;

-- 2. Tabela za veterinarje in veterinarske postaje
CREATE TABLE Veterinarji (
    id_veterinarja INT PRIMARY KEY AUTO_INCREMENT,
    ime VARCHAR(50) NOT NULL,
    priimek VARCHAR(50) NOT NULL,
    stevilka_licence VARCHAR(30) UNIQUE NOT NULL,
    veterinarska_postaja VARCHAR(100) NOT NULL,
    telefon VARCHAR(20) NOT NULL
);

-- 3. Tabela za katalog zdravil in cepiv
CREATE TABLE Zdravila (
    id_zdravila INT PRIMARY KEY AUTO_INCREMENT,
    naziv_zdravila VARCHAR(100) NOT NULL,
    ucinkovina VARCHAR(100) NOT NULL,
    karenca_mleko_dni INT NOT NULL DEFAULT 0, -- število dni prepovedi oddaje mleka
    karenca_meso_dni INT NOT NULL DEFAULT 0,  -- število dni prepovedi zakola
    enota_mere VARCHAR(20) NOT NULL DEFAULT 'ml'  
);

-- 4. Tabela za zdravstvene preglede in posege
CREATE TABLE Zdravstveni_pregledi (
    id_pregleda INT PRIMARY KEY AUTO_INCREMENT,
    id_goveda INT NOT NULL,
    id_veterinarja INT NOT NULL,
    datum_pregleda DATETIME NOT NULL,
    simptomi VARCHAR(1000) NOT NULL,
    diagnoza VARCHAR(255) NOT NULL,
    telesna_temperatura DECIMAL(4,1) NOT NULL,
    opombe VARCHAR(1000) NOT NULL,
    FOREIGN KEY (id_goveda) REFERENCES Govedo(id_goveda) ON DELETE RESTRICT,
    FOREIGN KEY (id_veterinarja) REFERENCES Veterinarji(id_veterinarja) ON DELETE RESTRICT
);

-- 5. Tabela za predpisano zdravljenje
CREATE TABLE Terapije (
    id_terapije INT PRIMARY KEY AUTO_INCREMENT,
    id_pregleda INT NOT NULL,
    id_zdravila INT NOT NULL,
    odmerek DECIMAL(8,2) NOT NULL,
    nacin_aplikacije ENUM('Intramuskularno', 'Intravenozno', 'Peroralno', 'Intramamarno') NOT NULL,
    -- Inekcija v mišico, inekcija v krvni obtok, zaužije skozi usta, nanos na vime
    datum_zacetka DATE NOT NULL,
    datum_konca DATE NOT NULL,
    konec_karence_mleko DATE NOT NULL, 
    konec_karence_meso DATE NOT NULL,  
    FOREIGN KEY (id_pregleda) REFERENCES Zdravstveni_pregledi(id_pregleda) ON DELETE CASCADE,
    FOREIGN KEY (id_zdravila) REFERENCES Zdravila(id_zdravila) ON DELETE RESTRICT
);
