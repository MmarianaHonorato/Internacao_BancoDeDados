USE hospital_ucb;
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