CREATE TABLE Motoristas (
    IdMotorista INT PRIMARY KEY,
    Nome VARCHAR(100),
    CNH VARCHAR(20)
);

CREATE TABLE Viagens (
    IdViagem INT PRIMARY KEY,
    IdMotorista INT,
    Origem VARCHAR(100),
    Destino VARCHAR(100),
    Data DATE,
    DistanciaKm DECIMAL(10,2),
    FOREIGN KEY (IdMotorista) REFERENCES Motoristas(IdMotorista)
);

INSERT INTO Motoristas (IdMotorista, Nome, CNH) VALUES
(1, 'João Silva', '1234567890'),
(2, 'Maria Júlia', '9876543210'),
(3, 'Carlos Luiz', '4567891230');

INSERT INTO Viagens (IdViagem, IdMotorista, Origem, Destino, Data, DistanciaKm) VALUES
(1, 1, 'São Paulo', 'Rio de Janeiro', '2023-01-10', 430.5),
(2, 1, 'São Paulo', 'Belo Horizonte', '2023-01-15', 590.0),
(3, 2, 'Curitiba', 'Porto Alegre', '2023-01-20', 720.3);


SELECT V.*
FROM Viagens V
INNER JOIN Motoristas M ON V.IdMotorista = M.IdMotorista
WHERE M.IdMotorista = 1;

SELECT M.Nome, SUM(V.DistanciaKm) AS DistanciaTotal
FROM Motoristas M
LEFT JOIN Viagens V ON M.IdMotorista = V.IdMotorista
GROUP BY M.Nome;

SELECT *
FROM Viagens
WHERE DistanciaKm > 500;

SELECT M.Nome
FROM Motoristas M
LEFT JOIN Viagens V ON M.IdMotorista = V.IdMotorista
WHERE V.IdViagem IS NULL;
