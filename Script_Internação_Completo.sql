CREATE DATABASE hospital_ucb;

USE hospital_ucb;

CREATE TABLE ENDERECO (
    ID_Endereco INT PRIMARY KEY AUTO_INCREMENT,
    CEP VARCHAR(9) NOT NULL,
    Estado VARCHAR(2) NOT NULL,
    Cidade VARCHAR(100) NOT NULL,
    Numero VARCHAR(10) NOT NULL,
    Complemento VARCHAR(100)
);

CREATE TABLE PESSOA (
    CPF VARCHAR(14) PRIMARY KEY,
    Nome VARCHAR(255) NOT NULL,
    Data_Nascimento DATE NOT NULL,
    Telefone VARCHAR(20),
    Email VARCHAR(255) UNIQUE,
    ID_Endereco INT NOT NULL,
    FOREIGN KEY (ID_Endereco) REFERENCES ENDERECO(ID_Endereco)
);

CREATE TABLE PACIENTE (
    ID_Paciente INT PRIMARY KEY AUTO_INCREMENT,
    CPF_Pessoa VARCHAR(14) NOT NULL UNIQUE,
    FOREIGN KEY (CPF_Pessoa) REFERENCES PESSOA(CPF)
);

CREATE TABLE MEDICO (
    ID_Medico INT PRIMARY KEY AUTO_INCREMENT,
    CRM VARCHAR(20) NOT NULL UNIQUE,
    Especialidade VARCHAR(100) NOT NULL,
    CPF_Pessoa VARCHAR(14) NOT NULL UNIQUE,
    FOREIGN KEY (CPF_Pessoa) REFERENCES PESSOA(CPF)
);

CREATE TABLE ENFERMEIRO (
    ID_Enfermeiro INT PRIMARY KEY AUTO_INCREMENT,
    COREN VARCHAR(20) NOT NULL UNIQUE,
    CPF_Pessoa VARCHAR(14) NOT NULL UNIQUE,
    FOREIGN KEY (CPF_Pessoa) REFERENCES PESSOA(CPF)
);

CREATE TABLE LEITO (
    ID_Leito INT PRIMARY KEY AUTO_INCREMENT,
    Tipo ENUM('Enfermaria', 'Apartamento', 'UTI') NOT NULL,
    Status ENUM('Ocupado', 'Livre', 'Manutenção') NOT NULL
);

CREATE TABLE EXAME (
    ID_Exame INT PRIMARY KEY AUTO_INCREMENT,
    Nome VARCHAR(150) NOT NULL,
    Descricao TEXT
);

CREATE TABLE INTERNACAO (
    ID_Internacao INT PRIMARY KEY AUTO_INCREMENT,
    Data_Entrada DATETIME NOT NULL,
    Data_Alta DATETIME,
    Diagnostico TEXT,
    ID_Paciente INT NOT NULL,
    ID_Medico INT NOT NULL,
    ID_Enfermeiro INT NOT NULL,
    ID_Leito INT NOT NULL,
    FOREIGN KEY (ID_Paciente) REFERENCES PACIENTE(ID_Paciente),
    FOREIGN KEY (ID_Medico) REFERENCES MEDICO(ID_Medico),
    FOREIGN KEY (ID_Enfermeiro) REFERENCES ENFERMEIRO(ID_Enfermeiro),
    FOREIGN KEY (ID_Leito) REFERENCES LEITO(ID_Leito)
);

CREATE TABLE PEDIDO_EXAME (
    ID_Pedido INT PRIMARY KEY AUTO_INCREMENT,
    ID_Internacao INT NOT NULL,
    ID_Exame INT NOT NULL,
    FOREIGN KEY (ID_Internacao) REFERENCES INTERNACAO(ID_Internacao),
    FOREIGN KEY (ID_Exame) REFERENCES EXAME(ID_Exame)
);

INSERT INTO ENDERECO (CEP, Estado, Cidade, Numero, Complemento) VALUES
('72120-100', 'DF', 'Brasília', '10', 'Apto 201'),
('71900-200', 'DF', 'Águas Claras', 'SN', 'Lote 5'),
('72300-000', 'DF', 'Samambaia', '25', 'Casa A'),
('70750-100', 'DF', 'Asa Norte', '302', 'Bloco C');

INSERT INTO PESSOA (CPF, Nome, Data_Nascimento, Telefone, Email, ID_Endereco) VALUES
('111.111.111-11', 'Ana Carolina', '1995-05-15', '(61) 98888-1111', 'ana.carolina@email.com', 1),
('222.222.222-22', 'Dr. Ricardo Borges', '1980-02-20', '(61) 98888-2222', 'ricardo.borges@email.com', 2),
('333.333.333-33', 'Enf. Joana Silva', '1990-11-30', '(61) 98888-3333', 'joana.silva@email.com', 3),
('444.444.444-44', 'Carlos Eduardo', '2001-08-10', '(61) 98888-4444', 'carlos.eduardo@email.com', 4);

INSERT INTO PACIENTE (CPF_Pessoa) VALUES ('111.111.111-11'), ('444.444.444-44');
INSERT INTO MEDICO (CRM, Especialidade, CPF_Pessoa) VALUES ('CRM/DF 12345', 'Cardiologia', '222.222.222-22');
INSERT INTO ENFERMEIRO (COREN, CPF_Pessoa) VALUES ('COREN/DF 54321', '333.333.333-33');

INSERT INTO LEITO (Tipo, Status) VALUES
('Apartamento', 'Ocupado'),
('UTI', 'Livre'),
('Enfermaria', 'Manutenção');

INSERT INTO EXAME (Nome, Descricao) VALUES
('Hemograma Completo', 'Análise de células sanguíneas. Requer jejum de 8 horas.'),
('Raio-X do Tórax', 'Imagem do tórax para avaliar pulmões e coração.');

INSERT INTO INTERNACAO (Data_Entrada, Diagnostico, ID_Paciente, ID_Medico, ID_Enfermeiro, ID_Leito) VALUES
('2025-09-23 14:30:00', 'Insuficiência cardíaca', 1, 1, 1, 1);

INSERT INTO PEDIDO_EXAME (ID_Internacao, ID_Exame) VALUES (1, 1), (1, 2);

SELECT 
    i.ID_Internacao,
    p_paciente.Nome AS Nome_Paciente,
    p_medico.Nome AS Nome_Medico,
    i.Data_Entrada,
    i.Diagnostico,
    l.Tipo AS Tipo_Leito,
    l.ID_Leito AS Numero_Leito
FROM 
    INTERNACAO i
JOIN 
    PACIENTE pac ON i.ID_Paciente = pac.ID_Paciente
JOIN 
    PESSOA p_paciente ON pac.CPF_Pessoa = p_paciente.CPF
JOIN 
    MEDICO m ON i.ID_Medico = m.ID_Medico
JOIN 
    PESSOA p_medico ON m.CPF_Pessoa = p_medico.CPF
JOIN 
    LEITO l ON i.ID_Leito = l.ID_Leito
WHERE 
    i.Data_Alta IS NULL;

SELECT
    p.Nome AS Nome_Paciente,
    e.Nome AS Nome_Exame,
    i.Data_Entrada
FROM
    PEDIDO_EXAME pe
JOIN
    EXAME e ON pe.ID_Exame = e.ID_Exame
JOIN
    INTERNACAO i ON pe.ID_Internacao = i.ID_Internacao
JOIN
    PACIENTE pac ON i.ID_Paciente = pac.ID_Paciente
JOIN
    PESSOA p ON pac.CPF_Pessoa = p.CPF
WHERE
    p.Nome = 'Ana Carolina';

UPDATE INTERNACAO
SET Data_Alta = NOW()
WHERE ID_Internacao = 1;

UPDATE LEITO
SET Status = 'Livre'
WHERE ID_Leito = 1;

SELECT * FROM LEITO WHERE ID_Leito = 1;

SELECT * FROM INTERNACAO WHERE ID_Internacao = 1;