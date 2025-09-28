USE hospital_ucb;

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
