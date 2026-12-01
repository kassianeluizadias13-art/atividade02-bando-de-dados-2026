
CREATE TABLE clinica(
nome_clinica VARCHAR(50),
)

SELECT * FROM consulta

SELECT * FROM animal



CREATE TABLE procedimento(
nome_procedimento VARCHAR(100),
)

CREATE TYPE TIPO_PROCEDIMENTO AS ENUM 
('VACINA', 'EXAME', 'LIMPEZA DENTÁRIA', 'CIRURGIA', 'OUTRO');

CREATE TABLE consulta(
id_consulta SERIAL PRIMARY KEY,
data_consulta TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
animal_consulta TEXT NOT NULL
)

CREATE TABLE consulta_procedimento(
	id_consulta_procedimento SERIAL PRIMARY KEY,
	tipo TIPO_PROCEDIMENTO,
	id_tutor INT NOT NULL REFERENCES tutor(id_tutor)
	id_animal INT NOT NULL REFERENCES animal(id_animal)

)

CREATE TABLE tutor(
id_tutor SERIAL PRIMARY KEY,
nome VARCHAR(100) NOT NULL,
data_cadastro_tutor TIMESTAMP DEFAULT CURRENT_TIMESTAMP
nome_procedimento

)

CREATE TABLE animal (
id_animal SERIAL PRIMARY KEY
)

CREATE TABLE fichaMedica_animal (
id_animal INT NOT NULL UNIQUE REFERENCES animal(id_animal),
peso INT,
idade VARCHAR(50) NOT NULL,
raca VARCHAR(50) NOT NULL,
tipo VARCHAR(50)NOT NULL,
data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
animal_consulta VARCHAR(100)
)