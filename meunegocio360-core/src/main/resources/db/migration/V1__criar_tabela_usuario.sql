-- Collation sem distinção de maiúsculas e acentos (RNF-BE-26), equivalente à
-- utf8mb4_0900_ai_ci do MySQL. O PostgreSQL 18 aceita LIKE com collations não
-- determinísticas, então as buscas "contém" continuam ignorando caixa e acento.
CREATE COLLATION IF NOT EXISTS ci_ai (
    provider = icu,
    locale = 'und-u-ks-level1',
    deterministic = false
);

CREATE TABLE usuario (
    id UUID NOT NULL,
    nome VARCHAR(120) NOT NULL,
    email VARCHAR(160) COLLATE ci_ai NOT NULL,
    senha_hash VARCHAR(100) NOT NULL,
    perfil VARCHAR(20) NOT NULL,
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    tentativas_falhas INT NOT NULL DEFAULT 0,
    bloqueado_ate TIMESTAMPTZ NULL,
    ultimo_login_em TIMESTAMPTZ NULL,
    criado_em TIMESTAMPTZ NOT NULL,
    atualizado_em TIMESTAMPTZ NOT NULL,
    versao BIGINT NOT NULL DEFAULT 0,
    CONSTRAINT pk_usuario PRIMARY KEY (id),
    CONSTRAINT uk_usuario_email UNIQUE (email)
);
