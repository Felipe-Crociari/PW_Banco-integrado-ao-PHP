CREATE DATABASE ETEC; 

 USE ETEC

CREATE TABLE ALUNOS( 

cd_aluno INT NOT NULL auto_increment PRIMARY KEY, 

nm_aluno VARCHAR(80) NOT NULL, 

ds_matricula VARCHAR(5) NOT NULL, 

ds_email VARCHAR(80) NOT NULL 

); 

 

Base: 

INSERT INTO ALUNOS (nm_aluno, ds_matricula, ds_email) VALUES(); 

 

INSERT INTO ALUNOS (nm_aluno, ds_matricula, ds_email) VALUES (“Brenno”, “25099”, “BRENNO@GMAIL.COM”); 

 

INSERT INTO ALUNOS (nm_aluno, ds_matricula, ds_email) VALUES(“Dandara”, “25072”,”dandaranavarro2@gmail.com”); 

 

INSERT INTO ALUNOS (nm_aluno, ds_matricula, ds_email) VALUES(“Nicollas”, “25130”,”nicollas.mello01@aluno.cps.sp.gov.br); 

 

INSERT INTO ALUNOS (nm_aluno, ds_matricula, ds_email) VALUES(“Matheus”, “25048”,  “matheus.lima45@aluno.cps.sp.gov.br”); 

INSERT INTO ALUNOS (nm_aluno, ds_matricula, ds_email) VALUES(‘Luan’, ‘26213’,  ‘luan.costa4@aluno.cps.sp.gov.br’); 

 

INSERT INTO ALUNOS (nm_aluno, ds_matricula, ds_email)  VALUES( ‘Lucas Cintra dos Reis’,  ‘25283’, ‘lcintra2010@gmail.com’); 
 
INSERT INTO ALUNOS (nm_aluno, ds_matricula, ds_email)  VALUES( ‘Pedro Henrique França Ribeiro’,  ‘25200’, ‘pedro.ribeiro34@aluno.cps.sp.gov.br’); 

 

INSERT INTO ALUNOS (nmaluno, ds_matricula, ds_email) VALUES(); 

 

IINSERT INTO ALUNOS (nm_aluno, ds_matricula, ds_email) VALUES(“talita macedo de oliveira”,”25079”,”talita.oliveira9157@gmail.com”); 

 

 

INSERT INTO ALUNOS (nmaluno, ds_matricula, ds_email) VALUES(“gustavo”,”25027”,”gustavinhoale15@gmail.com”); 

 

INSERT INTO ALUNOS (nm_aluno, ds_matricula, ds_email) VALUES(“Davi Santos Inácio Araújo”, “25139”, “davi.araujo12@aluno.cps.sp.gov.br”); 

 

INSERT INTO ALUNOS (nm_aluno, ds_matricula, ds_email) VALUES("Bruna", "25100", "bpaschotto@gmail.com"); 

 

INSERT INTO ALUNOS (nm_aluno, ds_matricula, ds_email) VALUES('Higa', 25137, 'matheusrossihigaaa@gmail.com'); 

 

INSERT INTO ALUNOS (nm_aluno, ds_matricula, ds_email) VALUES('Karoliny', 26233, 'karoliny.menezess@gmail.com '); 

 

INSERT INTO ALUNOS (nm_aluno, ds_matricula, ds_email) VALUES("LK", 25093, "lucas.costa41@aluno.cps.sp.gov.br"); 

 

INSERT INTO ALUNOS (nm_aluno, ds_matricula, ds_email) VALUES("Guilherme Café", 25062, "guizitolevi@gmail.com"); 

 

INSERT INTO ALUNOS (nm_aluno, ds_matricula, ds_email) VALUES (“Levi”, “25094”, "levi.antoniassi@gmail.com"); 

 

 INSERT INTO ALUNOS (nm_aluno, ds_matricula, ds_email) VALUES("Giovanna", "25208", "borgesdesouzasantosgi@gmail.com"); 

INSERT INTO ALUNOS (nm_aluno, ds_matricula, ds_email) VALUES(‘Matheus Vittoretti Amoroso da Costa’, ‘25185’, ‘matheus.costa35@aluno.cps.sp.gov.br’); 

 

INSERT INTO ALUNOS (nm_aluno, ds_matricula, ds_matricula, ds_email) VALUES("Thiago Camilo", "25064", "thiagodscamilo@gmail.com"); 

 

INSERT INTO ALUNOS (nm_aluno, ds_matricula, ds_email) VALUES(“kaio”, “25056”, “kaionovais27@gmail.com”); 

 

INSERT INTO ALUNOS (nm_aluno, ds_matricula, ds_email) VALUES (“Matheus Rocha Silva”, “25090”, “matheus.rocha.silva.2010@gmail.com”); 

 

INSERT INTO ALUNOS (nm_aluno, ds_matricula, ds_email) VALUES(“Marco”, “25105”, “marco.pinho@aluno.cps.sp.gov.br”); 

 

INSERT INTO ALUNOS (nm_aluno, ds_matricula, ds_email) VALUES(“João Victor Rodrigues”, ”25182”, "joegao121@gmail.com"); 

 

INSERT INTO ALUNOS (nm_aluno, ds_matricula, ds_email) VALUES('Luccas Santos Barbosa’,’25191’,’Luccas.barbosa@aluno.cps.sp.gov.br’); 

 

INSERT INTO ALUNOS (nm_aluno, ds_matricula, ds_email)  VALUES("Ricard", “25163”, "ricardhenriqu@gmail.com"); 

,INSERT INTO ALUNOS (nm_aluno, ds_matricula, ds_email) VALUES (“Lucas de lorena lima ”, “25199”, lucaslorenalima892@gmail); 

 

 

 

 

INSERT INTO ALUNOS (nm_aluno, ds_matricula, ds_email) VALUES('joao Barbosa’,’25191’,’Luccas.barbosa@aluno.cps.sp.gov.br’); 

 

 

INSERT INTO ALUNOS (nm_aluno, ds_matricula, ds_email) VALUES(“Bruno”,”25212”,”Bruno.conceicao01@aluno.cps.sp.gov.br”); 

 

INSERT INTO ALUNOS (nm_aluno, ds_matricula, ds_email) VALUES (“murilo”, “26230”, murilodeoliveirachaga@gmail.com); 

 

 

INSERT INTO ALUNOS (nm_aluno, ds_matricula, ds_email) VALUES (“Arthur”, “25213”, “arthur.paixao01@aluno.cps.sp.gov.br”);  

INSERT INTO ALUNOS 

(nm_aluno, ds_matricula, ds_email) VALUES (“Guilherme mendes”, “25172”, 

guilherme.oliveira142@aluno.cps.sp.gov.br); 

CREATE TABLE PROFESSORES (
    cd_professor INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nm_professor VARCHAR(80) NOT NULL,
    ds_email VARCHAR(80) NOT NULL
);

CREATE TABLE DISCIPLINAS (
    cd_disciplina INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nm_disciplina VARCHAR(80) NOT NULL,
    cd_professor INT NOT NULL,
    FOREIGN KEY (cd_professor) REFERENCES PROFESSORES(cd_professor)
);

INSERT INTO PROFESSORES (nm_professor, ds_email) VALUES 
('Carlos Silva', 'carlos.silva@etec.sp.gov.br'),
('Ana Paula', 'ana.paula@etec.sp.gov.br');

INSERT INTO DISCIPLINAS (nm_disciplina, cd_professor) VALUES 
('Banco de Dados', 1),
('Programação Web', 2),
('Lógica de Programação', 1);