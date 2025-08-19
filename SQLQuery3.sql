--1
CREATE TABLE Escolas(
	IdAluno INT PRIMARY KEY,
	Nome NVARCHAR(100) NOT NULL,
	DataDeNascimento DATETIME,
);

CREATE TABLE Notas(
	IdNota INT PRIMARY KEY,
	IdAluno INT,
	FOREIGN KEY (IdALuno) REFERENCES Escolas(IdAluno),
	Disciplina NVARCHAR(255) NOT NULL,
	Nota DECIMAL,
);

INSERT INTO Escolas (IdAluno, Nome, DataDeNascimento) VALUES (1,'Guilherme', 31/10)
INSERT INTO Escolas (IdAluno, Nome, DataDeNascimento) VALUES (2,'Julia', 06/09)

INSERT INTO Notas (IdNota, IdAluno, Disciplina, Nota) VALUES (1, 1, 'Matemática', 8)
INSERT INTO Notas (IdNota, IdAluno, Disciplina, Nota) VALUES (2, 2, 'Educação Física', 8)

SELECT * FROM Notas WHERE Nota >= 7
SELECT AVG (Nota) Media FROM Notas
WHERE IdAluno NOT IN (SELECT IdAluno FROM Notas);

SELECT * FROM Escolas
SELECT * FROM Notas

--2
CREATE TABLE Filmes (
    IdFilme INT PRIMARY KEY,
    Titulo VARCHAR(100),
    Genero VARCHAR(50),
    Ano INT
);

CREATE TABLE Sessoes (
    IdSessao INT PRIMARY KEY,
    IdFilme INT, Data DATE,
    Hora TIME,
    FOREIGN KEY (IdFilme) REFERENCES Filmes(IdFilme)
);

INSERT INTO Filmes (IdFilme, Titulo, Genero, Ano) VALUES
(1, 'Vingadores', 'Ação', 2023),
(2, 'Velozes e Furiosos', 'Ação', 2021),
(3, 'O Rei Leão', 'Animação', 2019),
(4, 'Pantera Negra', 'Ação', 2018),
(5, 'Elementos', 'Animação', 2023);

INSERT INTO Sessoes (IdSessao, IdFilme, Data, Hora) VALUES
(1, 1, '2025-08-20', '17:00:00'),
(2, 2, '2025-08-21', '21:00:00'),
(3, 3, '2025-08-18', '22:00:00'),
(4, 1, '2025-08-22', '19:00:00'),
(5, 5, '2025-08-19', '16:30:00');

SELECT * FROM Filmes WHERE Genero = 'Ação';
SELECT * FROM Filmes WHERE Ano >= 2020

--3
CREATE TABLE Pacientes(
IdPaciente INT PRIMARY KEY,
Nome NVARCHAR(100) NOT NULL,
DataNascimento DATETIME
);

CREATE TABLE Consultas(
IdConsulta INT PRIMARY KEY,
IdPaciente INT,
FOREIGN KEY (IdPaciente) REFERENCES Pacientes(IdPaciente),
DataConsulta DATETIME,
Medico NVARCHAR(100) NOT NULL
);

SELECT * FROM Pacientes WHERE IdPaciente NOT IN (SELECT IdPaciente FROM Consultas);

--4
CREATE TABLE Albuns(
IdAlbum INT PRIMARY KEY,
Nome NVARCHAR(100) NOT NULL,
Artista NVARCHAR(100) NOT NULL,
AnoLancamento DATETIME,
);

CREATE TABLE Musicas(
IdMusica INT PRIMARY KEY,
IdAlbum INT FOREIGN KEY (IdAlbum) REFERENCES Albuns (IdAlbum),
Titulo NVARCHAR(100) NOT NULL,
DuracaoSegundos NVARCHAR(100) NOT NULL,
);

INSERT INTO Albuns (IdAlbum, Nome, Artista, AnoLancamento) VALUES
(1, 'Reinventar', 'Belo', 2014)
INSERT INTO Musicas (IdMusica, IdAlbum, Titulo, DuracaoSegundos) VALUES
(1, 1,	'Desafio', '2:30'),
(2, 1, 'Instinto', '3:00'),
(3, 1, 'Direito de Te Amar', '3:33');

SELECT * FROM Musicas WHERE IdAlbum = 1

--5
CREATE TABLE Motoristas(
IdMotorista INT PRIMARY KEY,
Nome NVARCHAR(100) NOT NULL,
CNH NVARCHAR(100) NOT NULL,
);

CREATE TABLE Viagens(
IdViagem INT PRIMARY KEY,
IdMotorista INT FOREIGN KEY (IdMotorista) REFERENCES Motoristas (IdMotorista),
Origem NVARCHAR(100) NOT NULL,
Destino NVARCHAR(100) NOT NULL,
DistanciaKm NVARCHAR(100) NOT NULL,
);

INSERT INTO Motoristas (IdMotorista, Nome, CNH) VALUES (1, 'Gui', '0774421')

INSERT INTO Viagens (IdViagem, IdMotorista, Origem, Destino, DistanciaKm) VALUES 
(1, 1, 'São Paulo', 'Rio de Janeiro', 430),
(2, 1, 'Rio de Janeiro', 'Belo Horizonte', 440);

SELECT * FROM Motoristas
SELECT * FROM Viagens WHERE IdMotorista = 1