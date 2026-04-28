-- Создаём расширения
CREATE EXTENSION IF NOT EXISTS "pgcrypto";
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Создаём роли для приложения
CREATE ROLE app_rw WITH LOGIN PASSWORD 'zentraq_rw';
CREATE ROLE app_ro WITH LOGIN PASSWORD 'zentraq_ro';
CREATE ROLE migrator WITH LOGIN PASSWORD 'zentraq_migrator';

-- Даём права на базу данных
GRANT CONNECT ON DATABASE zentraq TO app_rw;
GRANT CONNECT ON DATABASE zentraq TO app_ro;
GRANT CONNECT ON DATABASE zentraq TO migrator;

-- Права на схему
GRANT USAGE ON SCHEMA public TO app_rw;
GRANT USAGE ON SCHEMA public TO app_ro;
GRANT ALL ON SCHEMA public TO migrator;

-- app_rw может читать и писать
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_rw;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_rw;

-- app_ro только читает
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_ro;

-- migrator может всё включая DDL
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migrator;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migrator;

-- Применяем права автоматически для новых таблиц
ALTER DEFAULT PRIVILEGES IN SCHEMA public
    GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO app_rw;

ALTER DEFAULT PRIVILEGES IN SCHEMA public
    GRANT SELECT ON TABLES TO app_ro;

ALTER DEFAULT PRIVILEGES IN SCHEMA public
    GRANT ALL ON TABLES TO migrator;