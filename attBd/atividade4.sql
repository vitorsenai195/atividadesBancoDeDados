CREATE TABLE Albuns (
    IdAlbum INT PRIMARY KEY,
    Nome VARCHAR(100),
    Artista VARCHAR(100),
    AnoLancamento INT
);

CREATE TABLE Musicas (
    IdMusica INT PRIMARY KEY,
    IdAlbum INT,
    Titulo VARCHAR(100),
    DuracaoSegundos INT,
    FOREIGN KEY (IdAlbum) REFERENCES Albuns(IdAlbum)
);

INSERT INTO Albuns (IdAlbum, Nome, Artista, AnoLancamento) VALUES
(1, 'Album A', 'Artista X', 2020),
(2, 'Album B', 'Artista Y', 2021),
(3, 'Album C', 'Artista X', 2019);

INSERT INTO Musicas (IdMusica, IdAlbum, Titulo, DuracaoSegundos) VALUES
(1, 1, 'Musica 1', 210),
(2, 1, 'Musica 2', 320),
(3, 1, 'Musica 3', 180),
(4, 2, 'Musica 4', 400),
(5, 2, 'Musica 5', 260),
(6, 3, 'Musica 6', 600);

SELECT m.Titulo, m.DuracaoSegundos
FROM Musicas m
INNER JOIN Albuns a ON m.IdAlbum = a.IdAlbum
WHERE a.Nome = 'Album A';

SELECT a.Artista, COUNT(m.IdMusica) AS TotalMusicas
FROM Albuns a
INNER JOIN Musicas m ON a.IdAlbum = m.IdAlbum
GROUP BY a.Artista;

SELECT a.Nome, a.Artista, SUM(m.DuracaoSegundos) AS DuracaoTotal
FROM Albuns a
INNER JOIN Musicas m ON a.IdAlbum = m.IdAlbum
GROUP BY a.IdAlbum, a.Nome, a.Artista
ORDER BY DuracaoTotal DESC
LIMIT 1;  
SELECT m.Titulo, a.Nome AS Album, a.Artista, m.DuracaoSegundos
FROM Musicas m
INNER JOIN Albuns a ON m.IdAlbum = a.IdAlbum
WHERE m.DuracaoSegundos > 300;
