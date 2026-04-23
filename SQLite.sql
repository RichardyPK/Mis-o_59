PRAGMA foreign_keys = ON;

-- DROP TABLES
DROP TABLE IF EXISTS professor_ministra_disciplina;
DROP TABLE IF EXISTS matricula;
DROP TABLE IF EXISTS professor;
DROP TABLE IF EXISTS disciplina;
DROP TABLE IF EXISTS aluno;

-- TABELA PROFESSOR
CREATE TABLE professor (
    matricula_funcional VARCHAR(6) PRIMARY KEY,
    nome VARCHAR(60) NOT NULL,
    valor_hora_aula REAL
);

-- TABELA DISCIPLINA
CREATE TABLE disciplina (
    codigo_disciplina INTEGER PRIMARY KEY,
    nome VARCHAR(60),
    carga_horaria_total INTEGER
);

-- TABELA ALUNO
CREATE TABLE aluno (
    cpf VARCHAR(11) PRIMARY KEY,
    data_nascimento DATE,
    nome_completo VARCHAR(60),
    endereco_completo VARCHAR(100),
    genero VARCHAR(10),
    etnia VARCHAR(20)
);

-- RELAÇÃO PROFESSOR x DISCIPLINA
CREATE TABLE professor_ministra_disciplina (
    codigo INTEGER,
    matricula_funcional VARCHAR(6),
    PRIMARY KEY (codigo, matricula_funcional),
    FOREIGN KEY (codigo) REFERENCES disciplina(codigo_disciplina),
    FOREIGN KEY (matricula_funcional) REFERENCES professor(matricula_funcional)
);

-- MATRÍCULA
CREATE TABLE matricula (
    numero_matricula INTEGER,
    codigo INTEGER,
    cpf VARCHAR(11),
    data_hora TEXT,
    status_matricula VARCHAR(20),
    PRIMARY KEY (numero_matricula, codigo, cpf),
    FOREIGN KEY (codigo) REFERENCES disciplina(codigo_disciplina),
    FOREIGN KEY (cpf) REFERENCES aluno(cpf)
);

-- PROFESSORES
INSERT INTO professor VALUES
('P001','Carlos Silva',50),
('P002','Ana Souza',60),
('P003','João Lima',55),
('P004','Mariana Alves',70),
('P005','Lucas Rocha',65),
('P006','Fernanda Costa',58),
('P007','Rafael Gomes',62),
('P008','Juliana Martins',75),
('P009','Bruno Pereira',68),
('P010','Patricia Fernandes',72);

-- DISCIPLINAS
INSERT INTO disciplina VALUES
(1,'Banco de Dados',80),
(2,'Programação',100),
(3,'Redes',60),
(4,'Segurança',70),
(5,'Engenharia Software',90),
(6,'Algoritmos',80),
(7,'Sistemas Operacionais',75),
(8,'Web',85),
(9,'Inteligência Artificial',95),
(10,'Cloud Computing',88);

-- ALUNOS
INSERT INTO aluno VALUES
('14584785478','2000-01-01','Aluno 1','Rua Tabuina','M','Branca'),
('24584745848','2000-02-02','Aluno 2','Rua Boa Vista','F','Parda'),
('47854512141','2000-03-03','Aluno 3','Rua Castanha','M','Negra'),
('44784214442','2000-04-04','Aluno 4','Rua Dominos','F','Branca'),
('12474549854','2000-05-05','Aluno 5','Rua Emerald','M','Parda'),
('14174515654','2000-06-06','Aluno 6','Rua Fulanos','F','Negra'),
('78547986414','2000-07-07','Aluno 7','Rua Guatemala','M','Branca'),
('87565145232','2000-08-08','Aluno 8','Rua Hita','F','Parda'),
('47895421465','2000-09-09','Aluno 9','Rua Itabua','M','Negra'),
('47564865421','2000-10-10','Aluno 10','Rua Jota Santos','F','Branca');

-- PROFESSOR MINISTRA DISCIPLINA
INSERT INTO professor_ministra_disciplina VALUES
(1,'P001'),
(2,'P002'),
(3,'P003'),
(4,'P004'),
(5,'P005'),
(6,'P006'),
(7,'P007'),
(8,'P008'),
(9,'P009'),
(10,'P010');
INSERT INTO matricula VALUES
(1,1,'14584785478','2026-01-01','Ativa'),
(2,2,'24584745848','2026-01-02','Ativa'),
(3,3,'47854512141','2026-01-03','Ativa'),
(4,4,'44784214442','2026-01-04','Cancelada'),
(5,5,'12474549854','2026-01-05','Ativa'),
(6,6,'14174515654','2026-01-06','Ativa'),
(7,7,'78547986414','2026-01-07','Trancada'),
(8,8,'87565145232','2026-01-08','Ativa'),
(9,9,'47895421465','2026-01-09','Ativa'),
(10,10,'47564865421','2026-01-10','Ativa');


SELECT * FROM professor;
SELECT * FROM disciplina;
SELECT * FROM aluno;
SELECT * FROM professor_ministra_disciplina;
SELECT * FROM matricula;

SELECT * FROM sqlite_master WHERE type='table';