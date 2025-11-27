--b. Reescriba el conjunto de tablas normalizadas cumpliendo mínimo hasta 3FN
CREATE TABLE Interprete (
  IdInterprete INT PRIMARY KEY,
  NombreInterprete NVARCHAR(50),
  IdPais INT
)

CREATE TABLE Pais (
  IdPais INT PRIMARY KEY,
  NombrePais NVARCHAR(50)
)

CREATE TABLE Cancion (
  IdCancion INT PRIMARY KEY,
  TituloCancion NVARCHAR(50),
  IdIdioma INT,
  IdRitmo INT
)


CREATE TABLE Idioma (
  IdIdioma INT PRIMARY KEY,
  Idioma NVARCHAR(50)
)

CREATE TABLE Ritmo (
  IdRitmo INT PRIMARY KEY,
  Ritmo NVARCHAR(50)
)


CREATE TABLE ArtistaCancion (
  IdInterprete INT,
  IdCancion INT,
  PRIMARY KEY (IdInterprete, IdCancion),
  FOREIGN KEY (IdInterprete) REFERENCES Interprete(IdInterprete),
  FOREIGN KEY (IdCancion) REFERENCES Cancion(IdCancion)
)

--3. b. Normalice la tabla cumpliendo la 4FN y la 5FN.
CREATE TABLE Interpretacion(
    IdInterpretacion INT IDENTITY(1,1) PRIMARY KEY,
    Nombre VARCHAR(100) NOT NULL,
    Duracion INT NULL,
    --...
)

CREATE TABLE InterpretacionPlataforma(
    IdInterpretacion INT NOT NULL,
    IdPlataforma INT NOT NULL,
    PRIMARY KEY (IdInterpretacion, IdPlataforma),
    FOREIGN KEY (IdInterpretacion) REFERENCES Interpretacion(IdInterpretacion)
)

CREATE TABLE InterpretacionPais(
    IdInterpretacion INT NOT NULL,
    IdPais INT NOT NULL,
    PRIMARY KEY (IdInterpretacion, IdPais),
    FOREIGN KEY (IdInterpretacion) REFERENCES Interpretacion(IdInterpretacion)
)

