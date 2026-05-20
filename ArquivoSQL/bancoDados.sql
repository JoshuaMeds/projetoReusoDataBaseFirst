-- 1. USUÁRIOS
CREATE TABLE user_account (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    documento VARCHAR(255) NOT NULL,
    senha VARCHAR(255) NOT NULL,
    tipo VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE user_locador (
    id BIGINT PRIMARY KEY,
    saldo_disponivel DECIMAL(19,2) DEFAULT 0.00,
    CONSTRAINT fk_locador_user
        FOREIGN KEY (id) REFERENCES user_account(id)
        ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE user_locatario (
    id BIGINT PRIMARY KEY,
    forma_pagamento_principal VARCHAR(255),
    total_alugueis_realizados INT DEFAULT 0,
    CONSTRAINT fk_locatario_user
        FOREIGN KEY (id) REFERENCES user_account(id)
        ON DELETE CASCADE
) ENGINE=InnoDB;

-- 2. ATIVOS
CREATE TABLE ativo (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(255) NOT NULL,
    descricao TEXT,
    valor_diaria DECIMAL(19,2) NOT NULL,
    disponivel BOOLEAN DEFAULT TRUE,
    dono_id BIGINT NOT NULL,
    tipo VARCHAR(31) NOT NULL,
    CONSTRAINT fk_ativo_dono
        FOREIGN KEY (dono_id) REFERENCES user_account(id)
) ENGINE=InnoDB;

CREATE TABLE ativo_automovel (
    ativo_id BIGINT PRIMARY KEY,
    seguro_diario DECIMAL(19,2) NOT NULL,
    CONSTRAINT fk_auto_ativo
        FOREIGN KEY (ativo_id) REFERENCES ativo(id)
        ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE ativo_imovel (
    ativo_id BIGINT PRIMARY KEY,
    taxa_limpeza DECIMAL(19,2) NOT NULL,
    CONSTRAINT fk_imovel_ativo
        FOREIGN KEY (ativo_id) REFERENCES ativo(id)
        ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE ativo_item (
    ativo_id BIGINT PRIMARY KEY,
    caucao BOOLEAN DEFAULT FALSE,
    valor_caucao DECIMAL(19,2),
    CONSTRAINT fk_item_ativo
        FOREIGN KEY (ativo_id) REFERENCES ativo(id)
        ON DELETE CASCADE
) ENGINE=InnoDB;

-- 3. RESERVAS
CREATE TABLE reserva (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    ativo_id BIGINT,
    locatario_id BIGINT,
    data_inicio DATE NOT NULL,
    data_fim DATE NOT NULL,
    valor_total DECIMAL(19,2) NOT NULL,
    cancelada BOOLEAN DEFAULT FALSE,

    CONSTRAINT fk_reserva_ativo
        FOREIGN KEY (ativo_id) REFERENCES ativo(id),

    CONSTRAINT fk_reserva_locatario
        FOREIGN KEY (locatario_id) REFERENCES user_locatario(id)
) ENGINE=InnoDB;

-- 4. AVALIAÇÕES
CREATE TABLE avaliacoes (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    reserva_id BIGINT NOT NULL UNIQUE,
    nota INT NOT NULL,
    comentario TEXT,

    CONSTRAINT chk_nota CHECK (nota BETWEEN 0 AND 5),

    CONSTRAINT fk_avaliacao_reserva
        FOREIGN KEY (reserva_id)
        REFERENCES reserva(id)
        ON DELETE CASCADE
) ENGINE=InnoDB;

-- 5. LISTA DE DESEJOS
CREATE TABLE lista_desejos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    locatario_id BIGINT NOT NULL,
    ativo_id BIGINT NOT NULL,

    CONSTRAINT fk_lista_locatario
        FOREIGN KEY (locatario_id) REFERENCES user_locatario(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_lista_ativo
        FOREIGN KEY (ativo_id) REFERENCES ativo(id)
        ON DELETE CASCADE,

    CONSTRAINT unique_loc_ativo UNIQUE (locatario_id, ativo_id)
) ENGINE=InnoDB;