CREATE TABLE Alunos (
    Nome varchar(255) NULL,
    IdAlunos INT PRIMARY KEY,
    DataNascimento date
);

CREATE TABLE Notas (
    IdNota INT PRIMARY KEY,
    IdAlunos int,
    FOREIGN KEY (IdAlunos) REFERENCES Alunos(IdAlunos),
    Disciplina varchar(255),
    Nota decimal(3,1) NULL
);

INSERT INTO Alunos (IdAlunos, Nome, DataNascimento) VALUES
(1, 'Ana Silva', '2001-05-15'),
(2, 'Bruno Costa', '2000-11-22'),
(3, 'Carla Santos', '1999-07-03'),
(4, 'Daniel Oliveira', '2002-02-28'),
(5, 'Elisa Martins', '2001-09-10'),
(6, 'Felipe Rocha', '2000-04-17'),
(7, 'Gabriela Lima', '1998-12-05'),
(8, 'Henrique Alves', '2003-03-21'),
(9, 'Isabela Moreira', '2001-06-30'),
(10, 'João Pereira', '1999-08-14');

INSERT INTO Notas (IdNota, IdAlunos, Disciplina, Nota) VALUES
(1, 1, 'História', 7.8),
(2, 2, 'Matemática', 7.0),
(3, 3, 'Português', 7.5),
(4, 4, 'Matemática', 6.5),
(5, 5, 'Português', 8.0),
(6, 6, 'História', 7.2),
(7, 7, 'Matemática', 9.1),
(8, 8, 'Português', 6.2),
(9, 9, 'História', 7.9),
(10, 10, 'Português', 7.6);

SELECT *
FROM Alunos;
INNER JOIN Notas ON Alunos.IdAlunos=Notas.IdAlunos

SELECT AVG(Nota) NotaMediaHistoria FROM Notas
WHERE Disciplina='História'

SELECT AVG(Nota) NotaMediaPortugues FROM Notas
WHERE Disciplina='Português'

SELECT AVG(Nota) NotaMediaMatematica FROM Notas
WHERE Disciplina='Matemática'


SELECT *
FROM Alunos
INNER JOIN Notas ON Alunos.IdAlunos=Notas.IdAlunos
WHERE Nota>=7











