CREATE TABLE Pacientes(
   IdPaciente INT PRIMARY KEY,
   Nome VARCHAR(100),
   DataNascimento DATE
)
CREATE TABLE Consultas(
   IdConsulta INT PRIMARY KEY,
   IdPaciente INT,
   DataConsulta DATE,
   Medico NVARCHAR(100)
   FOREIGN KEY (IdPaciente) REFERENCES Pacientes(IdPaciente)
)

INSERT INTO Consultas (IdConsulta, IdPaciente, DataConsulta, Medico) VALUES
(1, 1, '2025-08-10', 'Dr. João'),
(2, 2, '2025-08-10', 'Dra. Carla'),
(3, 3, '2025-08-11', 'Dr. João'),
(4, 1, '2025-08-12', 'Dr. João'),
(5, 4, '2025-08-12', 'Dra. Carla');

INSERT INTO Pacientes (IdPaciente, Nome, DataNascimento) VALUES
(1, 'Maria Silva', '1980-05-12'),
(2, 'João Souza', '1975-09-20'),
(3, 'Ana Costa', '1990-01-15'),
(4, 'Pedro Oliveira', '2002-07-30'),
(5, 'Lucas Santos', '1965-03-08');


SELECT DISTINCT P.Nome, P.DataNascimento
FROM Pacientes P
JOIN Consultas C ON P.IdPaciente = C.IdPaciente
WHERE C.Medico = 'Dr. João';





















































