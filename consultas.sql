-- Consultas praticadas por Welder Castro com orientação durante o estudo.

-- 01. Exploração da base
SELECT * FROM atendimentos LIMIT 10;

-- 02. Validação de volume
SELECT COUNT(*) AS total_atendimentos FROM atendimentos;

-- 03. Volume por canal
SELECT canal, COUNT(*) AS total_atendimentos FROM atendimentos GROUP BY canal;

-- 04. Filtro pelo chat
SELECT * FROM atendimentos WHERE canal = 'Chat';

-- 05. Contagem de telefone
SELECT COUNT(*) AS total_telefone FROM atendimentos WHERE canal = 'Telefone';

-- 06. TMA geral
SELECT ROUND(AVG(duracao_segundos) / 60.0, 2) AS tma_minutos FROM atendimentos;

-- 07. TMA por canal
SELECT canal, ROUND(AVG(duracao_segundos) / 60.0, 2) AS tma_minutos FROM atendimentos GROUP BY canal;

-- 08. Taxa de resolução
SELECT COUNT(*) AS total, SUM(resolvido) AS total_resolvido, ROUND(100.0 * SUM(resolvido) / COUNT(*), 2) AS taxa_resolucao FROM atendimentos;

-- 09. Volume por equipe
SELECT e.nome_equipe, COUNT(*) AS total_atendimentos
FROM atendimentos a
JOIN atendentes t ON a.id_atendente = t.id_atendente
JOIN equipes e ON t.id_equipe = e.id_equipe
GROUP BY e.nome_equipe;

-- 10. Indicadores por equipe
SELECT e.nome_equipe, COUNT(*) AS total,
       ROUND(AVG(a.duracao_segundos) / 60.0, 2) AS tma,
       ROUND(100.0 * AVG(a.resolvido), 2) AS resolucao_pct
FROM atendimentos a
JOIN atendentes t ON a.id_atendente = t.id_atendente
JOIN equipes e ON t.id_equipe = e.id_equipe
GROUP BY e.nome_equipe
ORDER BY total DESC;

-- 11. Metas mensais
SELECT e.nome_equipe, m.mes, m.meta_atendimentos AS meta,
       COUNT(a.id_atendimento) AS realizado,
       ROUND(100.0 * COUNT(a.id_atendimento) / m.meta_atendimentos, 2) AS cumprimento_pct
FROM metas m
JOIN equipes e ON m.id_equipe = e.id_equipe
LEFT JOIN atendentes t ON t.id_equipe = e.id_equipe
LEFT JOIN atendimentos a ON a.id_atendente = t.id_atendente
     AND SUBSTR(a.data_atendimento, 1, 7) = m.mes
GROUP BY e.nome_equipe, m.mes, m.meta_atendimentos
ORDER BY m.mes, e.nome_equipe;

-- 12. Variação mensal da equipe C
WITH mensal AS (
    SELECT SUBSTR(a.data_atendimento, 1, 7) AS mes,
           COUNT(*) AS total
    FROM atendimentos a
    JOIN atendentes t ON a.id_atendente = t.id_atendente
    WHERE t.id_equipe = 3
    GROUP BY mes
)
SELECT mes, total,
       LAG(total) OVER (ORDER BY mes) AS mes_anterior,
       total - LAG(total) OVER (ORDER BY mes) AS variacao
FROM mensal;
