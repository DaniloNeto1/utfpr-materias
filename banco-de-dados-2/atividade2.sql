
CREATE TABLE aluguel_transacional (
    id SERIAL PRIMARY KEY,
    started_at TIMESTAMP,
    start_station_name TEXT,
    start_station_lat FLOAT,
    start_station_lng FLOAT,
    member_casual TEXT,
    ride_duration_min INT,
    bike_id TEXT
);


CREATE TABLE dim_tempo (
    id SERIAL PRIMARY KEY,
    data DATE,
    ano INT,
    mes INT,
    dia INT
);


CREATE TABLE dim_estacao (
    id SERIAL PRIMARY KEY,
    nome TEXT,
    latitude FLOAT,
    longitude FLOAT
);


CREATE TABLE dim_usuario (
    id SERIAL PRIMARY KEY,
    tipo TEXT
);


CREATE TABLE fato_aluguel (
    id SERIAL PRIMARY KEY,
    data_id INT REFERENCES dim_tempo(id),
    estacao_id INT REFERENCES dim_estacao(id),
    usuario_id INT REFERENCES dim_usuario(id),
    bike_id TEXT,
    duracao_min INT
);



--Tempo
INSERT INTO dim_tempo (data, ano, mes, dia)
SELECT DISTINCT 
    DATE(started_at),
    EXTRACT(YEAR FROM started_at)::INT,
    EXTRACT(MONTH FROM started_at)::INT,
    EXTRACT(DAY FROM started_at)::INT
FROM aluguel_transacional
WHERE started_at IS NOT NULL;

--Estação
INSERT INTO dim_estacao (nome, latitude, longitude)
SELECT DISTINCT 
    start_station_name, 
    start_station_lat, 
    start_station_lng
FROM aluguel_transacional
WHERE start_station_name IS NOT NULL;

--Usuário
INSERT INTO dim_usuario (tipo)
SELECT DISTINCT member_casual
FROM aluguel_transacional
WHERE member_casual IS NOT NULL;



INSERT INTO fato_aluguel (data_id, estacao_id, usuario_id, bike_id, duracao_min)
SELECT 
    t.id,
    e.id,
    u.id,
    a.bike_id,
    a.ride_duration_min
FROM aluguel_transacional a
JOIN dim_tempo t ON t.data = DATE(a.started_at)
JOIN dim_estacao e ON e.nome = a.start_station_name
JOIN dim_usuario u ON u.tipo = a.member_casual;



--Total de minutos por estação por mês
SELECT 
    e.nome AS estacao,
    t.ano,
    t.mes,
    SUM(f.duracao_min) AS total_minutos
FROM fato_aluguel f
JOIN dim_estacao e ON f.estacao_id = e.id
JOIN dim_tempo t ON f.data_id = t.id
GROUP BY e.nome, t.ano, t.mes
ORDER BY t.ano, t.mes, total_minutos DESC;

--Quantos aluguéis foram realizados por tipo de usuário em 2020?
SELECT 
    u.tipo,
    COUNT(*) AS total_alugueis
FROM fato_aluguel f
JOIN dim_usuario u ON f.usuario_id = u.id
JOIN dim_tempo t ON f.data_id = t.id
WHERE t.ano = 2020
GROUP BY u.tipo;

--Quais são as 5 estações com maior número de aluguéis por dia?
SELECT 
    t.data,
    e.nome AS estacao,
    COUNT(*) AS total_alugueis
FROM fato_aluguel f
JOIN dim_estacao e ON f.estacao_id = e.id
JOIN dim_tempo t ON f.data_id = t.id
GROUP BY t.data, e.nome
ORDER BY t.data, total_alugueis DESC
LIMIT 5;

--Qual a duração média de aluguel por tipo de usuário em cada mês?
SELECT 
    u.tipo,
    t.ano,
    t.mes,
    ROUND(AVG(f.duracao_min), 2) AS duracao_media
FROM fato_aluguel f
JOIN dim_usuario u ON f.usuario_id = u.id
JOIN dim_tempo t ON f.data_id = t.id
GROUP BY u.tipo, t.ano, t.mes
ORDER BY t.ano, t.mes, u.tipo;