-- Janela disponível nos objetos do S3
SELECT min(eventtime) AS inicio, max(eventtime) AS fim, count(*) AS eventos
FROM cloudtrail_logs_lab;

-- Comparar as origens localmente antes de anonimizar
SELECT useridentity.username AS usuario, eventname, sourceipaddress, useragent,
       count(*) AS chamadas, min(eventtime) AS inicio, max(eventtime) AS fim
FROM cloudtrail_logs_lab
WHERE useridentity.username = 'chaos'
GROUP BY 1, 2, 3, 4
ORDER BY chamadas DESC;

-- Verificar a autorização independentemente do nome do usuário
SELECT eventtime, useridentity.username, requestparameters, errorcode
FROM cloudtrail_logs_lab
WHERE eventname = 'AuthorizeSecurityGroupIngress'
ORDER BY eventtime;

-- Reproduzir a contagem por identidade no intervalo observado
SELECT useridentity.type AS tipo, useridentity.username AS usuario, count(*) AS quantidade
FROM cloudtrail_logs_lab
WHERE eventtime BETWEEN '2026-12-11T22:55:11Z' AND '2026-12-11T23:16:34Z'
GROUP BY 1, 2
ORDER BY quantidade DESC;
