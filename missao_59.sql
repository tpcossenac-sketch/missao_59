CREATE TABLE professor (
 matricula_funcional VARCHAR(6) PRIMARY KEY,
 nome VARCHAR(60) NOT NULL,
 valor_hora_aula DECIMAL(4,2)
);

CREATE TABLE disciplina (
 codigo VARCHAR(5) PRIMARY KEY,
 nome VARCHAR(60) NOT NULL,
 carga_horaria_total INT
);

CREATE TABLE professor_ministra_disciplina (
 fk_matricula_funcional VARCHAR(6) NOT NULL,
 fk_codigo_disciplina VARCHAR(5) NOT NULL,

 PRIMARY KEY (fk_matricula_funcional, fk_codigo_disciplina),
 FOREIGN KEY (fk_matricula_funcional) REFERENCES professor(matricula_funcional),
 FOREIGN KEY (fk_codigo_disciplina) REFERENCES disciplina(codigo)
);

CREATE TABLE aluno (
    cpf VARCHAR(11) PRIMARY KEY,
    data_nascimento TEXT,
    nome_completo VARCHAR(100),
    endereco_completo VARCHAR(150),
    genero VARCHAR(20),
    etnia VARCHAR(30)
);

CREATE TABLE matricula (
    numero_matricula INTEGER PRIMARY KEY,
    status_matricula VARCHAR(20),
    fk_cpf VARCHAR(11) NOT NULL,
    fk_codigo_disciplina VARCHAR(5) NOT NULL,

    FOREIGN KEY (fk_cpf) REFERENCES aluno(cpf),
    FOREIGN KEY (fk_codigo_disciplina) REFERENCES disciplina(codigo)
);

INSERT into professor (matricula_funcional, nome, valor_hora_aula)
VALUES ('812540', 'Ana Maria da Silva', 38.56),
       ('741258', 'Luiz de Souza', 27.33),
       ('587997', 'Leonardo Perim de Almeida', 45.98),
       ('587996', 'Marilza Amorim', 29.18),
       ('818745', 'Ana Silva', 35.18),
       ('548098', 'Bruno Costa', 40.89),
       ('330981', 'Carla Souza', 48.10),
       ('189045', 'Jocimar Amorim', 28.97),
       ('067601', 'Amanda Perim', 30.16),
       ('067101', 'Lourdes de Assis', 31.15);


INSERT into disciplina (codigo, nome, carga_horaria_total)
VALUES  ('WEB01', 'Desenvolvimento Web I', 160),
	    ('WEB02', 'Desenvolvimento Web II', 140),
	    ('PJF01', 'Projeto Final I', 140),
	    ('PJF02', 'Projeto Final II', 120),
	    ('PJF03', 'Projeto Final III', 120),
	    ('PYT01', 'Python I', 120),
	    ('PYT02', 'Python II', 100),
	    ('BD01', 'Banco de Dados I', 100),
	    ('BD02', 'Banco de Dados II', 100),
	    ('POO01', 'Programação Orientada a Objetos', 120);

INSERT INTO professor_ministra_disciplina (fk_matricula_funcional, fk_codigo_disciplina)
VALUES  ('812540', 'WEB01'), 
	    ('741258', 'WEB02'), 
        ('587997', 'PJF01'),
	    ('587996', 'PJF02'), 
        ('818745', 'PJF03'),
	    ('548098', 'PYT01'), 
        ('330981', 'PYT02'),
	    ('189045', 'BD01'), 
	    ('067601', 'BD02'),
	    ('067101', 'POO01');
        
INSERT INTO aluno 
VALUES ('11111111111','2005-01-10','Lucas Silva','Rua A','M','Branco'),
       ('22222222222','2004-02-15','Mariana Souza','Rua B','F','Pardo'),
       ('33333333333','2003-03-20','Pedro Lima','Rua C','M','Preto'),
       ('44444444444','2005-04-25','Ana Clara','Rua D','F','Branco'),
       ('55555555555','2002-05-30','João Pedro','Rua E','M','Pardo'),
       ('66666666666','2004-06-10','Beatriz Costa','Rua F','F','Branco'),
       ('77777777777','2003-07-12','Carlos Eduardo','Rua G','M','Preto'),
       ('88888888888','2005-08-14','Juliana Alves','Rua H','F','Pardo'),
       ('99999999999','2002-09-18','Rafael Santos','Rua I','M','Branco'),
       ('10101010101','2003-10-22','Fernanda Rocha','Rua J','F','Preto');
       
INSERT INTO matricula 
VALUES (1,'Ativa','11111111111','WEB01'),
       (2,'Ativa','22222222222','WEB02'),
       (3,'Trancada','33333333333','PJF01'),
       (4,'Ativa','44444444444','PJF02'),
       (5,'Ativa','55555555555','PJF03'),
       (6,'Concluida','66666666666','PYT01'),
       (7,'Ativa','77777777777','PYT02'),
       (8,'Ativa','88888888888','BD01'),
       (9,'Trancada','99999999999','BD02'),
       (10,'Ativa','10101010101','POO01');