PRAGMA foreign_keys=OFF;
BEGIN TRANSACTION;
CREATE TABLE professor (
id_professor INTEGER PRIMARY KEY,
nome TEXT NOT NULL,
email TEXT
);
INSERT INTO professor VALUES(1,'Carlos Silva','carlos@faculdade.com');
INSERT INTO professor VALUES(2,'Ana Souza','ana@faculdade.com');
CREATE TABLE aluno (
id_aluno INTEGER PRIMARY KEY,
nome TEXT NOT NULL,
idade INTEGER
);
INSERT INTO aluno VALUES(1,'João',20);
INSERT INTO aluno VALUES(2,'Maria',22);
INSERT INTO aluno VALUES(3,'Pedro',19);
CREATE TABLE disciplina (
id_disciplina INTEGER PRIMARY KEY,
nome TEXT NOT NULL,
id_professor INTEGER,
FOREIGN KEY (id_professor) REFERENCES professor(id_professor)
);
INSERT INTO disciplina VALUES(1,'Banco de Dados',1);
INSERT INTO disciplina VALUES(2,'Programação',2);
COMMIT;
