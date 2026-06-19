-- ============================================================
-- LUZDALU JÓIAS — BANCO DE DADOS
-- ETAPA 2: Estrutura Completa MySQL
-- Arquivo: database/luzdalu.sql
-- Versão: 1.0
-- ============================================================

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;
SET SQL_MODE = 'NO_AUTO_VALUE_ON_ZERO';

-- ============================================================
-- CRIAÇÃO DO BANCO
-- ============================================================
CREATE DATABASE IF NOT EXISTS `luzdalu_db`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE `luzdalu_db`;


-- ============================================================
-- 1. PERMISSÕES
-- Perfis de acesso ao painel administrativo
-- ============================================================
CREATE TABLE `permissoes` (
  `id`          INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `nome`        VARCHAR(80)  NOT NULL COMMENT 'Ex: Administrador, Gerente, Atendente',
  `descricao`   TEXT,
  `recursos`    JSON         NOT NULL COMMENT 'Array de slugs de recursos liberados',
  `ativo`       TINYINT(1)   NOT NULL DEFAULT 1,
  `criado_em`   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `atualizado_em` DATETIME   NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Perfis de permissão do painel administrativo';


-- ============================================================
-- 2. ADMINISTRADORES
-- Usuários do painel admin
-- ============================================================
CREATE TABLE `administradores` (
  `id`             INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `permissao_id`   INT UNSIGNED NOT NULL,
  `nome`           VARCHAR(120) NOT NULL,
  `email`          VARCHAR(180) NOT NULL,
  `senha_hash`     VARCHAR(255) NOT NULL,
  `avatar`         VARCHAR(255),
  `ultimo_acesso`  DATETIME,
  `token_reset`    VARCHAR(100),
  `token_expira`   DATETIME,
  `ativo`          TINYINT(1)   NOT NULL DEFAULT 1,
  `criado_em`      DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `atualizado_em`  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_admin_email` (`email`),
  KEY `fk_admin_permissao` (`permissao_id`),
  CONSTRAINT `fk_admin_permissao`
    FOREIGN KEY (`permissao_id`) REFERENCES `permissoes` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Usuários administradores do sistema';


-- ============================================================
-- 3. CLIENTES
-- Compradores cadastrados na loja
-- ============================================================
CREATE TABLE `clientes` (
  `id`             INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `nome`           VARCHAR(120) NOT NULL,
  `sobrenome`      VARCHAR(120) NOT NULL,
  `email`          VARCHAR(180) NOT NULL,
  `senha_hash`     VARCHAR(255) NOT NULL,
  `cpf`            VARCHAR(14),
  `telefone`       VARCHAR(20),
  `celular`        VARCHAR(20),
  `data_nascimento` DATE,
  `genero`         ENUM('M','F','O','N') DEFAULT NULL COMMENT 'M=Masc, F=Fem, O=Outro, N=Não informar',
  `avatar`         VARCHAR(255),
  `ultimo_acesso`  DATETIME,
  `token_reset`    VARCHAR(100),
  `token_expira`   DATETIME,
  `token_verificacao` VARCHAR(100),
  `email_verificado` TINYINT(1) NOT NULL DEFAULT 0,
  `newsletter`     TINYINT(1)  NOT NULL DEFAULT 0,
  `ativo`          TINYINT(1)  NOT NULL DEFAULT 1,
  `criado_em`      DATETIME    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `atualizado_em`  DATETIME    NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_cliente_email` (`email`),
  UNIQUE KEY `uq_cliente_cpf`   (`cpf`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Clientes cadastrados na loja';


-- ============================================================
-- 4. ENDEREÇOS
-- Múltiplos endereços por cliente
-- ============================================================
CREATE TABLE `enderecos` (
  `id`          INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `cliente_id`  INT UNSIGNED NOT NULL,
  `apelido`     VARCHAR(60)  NOT NULL DEFAULT 'Casa' COMMENT 'Ex: Casa, Trabalho',
  `destinatario` VARCHAR(120) NOT NULL,
  `cep`         VARCHAR(9)   NOT NULL,
  `logradouro`  VARCHAR(200) NOT NULL,
  `numero`      VARCHAR(20)  NOT NULL,
  `complemento` VARCHAR(100),
  `bairro`      VARCHAR(100) NOT NULL,
  `cidade`      VARCHAR(100) NOT NULL,
  `estado`      CHAR(2)      NOT NULL,
  `pais`        CHAR(2)      NOT NULL DEFAULT 'BR',
  `principal`   TINYINT(1)   NOT NULL DEFAULT 0,
  `criado_em`   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `atualizado_em` DATETIME   NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_endereco_cliente` (`cliente_id`),
  CONSTRAINT `fk_endereco_cliente`
    FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Endereços de entrega dos clientes';


-- ============================================================
-- 5. CATEGORIAS
-- Ex: Anéis, Colares, Pulseiras, Brincos
-- ============================================================
CREATE TABLE `categorias` (
  `id`           INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `nome`         VARCHAR(100) NOT NULL,
  `slug`         VARCHAR(120) NOT NULL,
  `descricao`    TEXT,
  `imagem`       VARCHAR(255),
  `icone`        VARCHAR(80)  COMMENT 'Classe Font Awesome',
  `meta_title`   VARCHAR(160),
  `meta_desc`    VARCHAR(320),
  `ordem`        SMALLINT     NOT NULL DEFAULT 0,
  `ativo`        TINYINT(1)   NOT NULL DEFAULT 1,
  `criado_em`    DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `atualizado_em` DATETIME    NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_categoria_slug` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Categorias principais de produtos';


-- ============================================================
-- 6. SUBCATEGORIAS
-- Ex: Anéis → Solitário, Alliance, Aparador
-- ============================================================
CREATE TABLE `subcategorias` (
  `id`           INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `categoria_id` INT UNSIGNED NOT NULL,
  `nome`         VARCHAR(100) NOT NULL,
  `slug`         VARCHAR(120) NOT NULL,
  `descricao`    TEXT,
  `imagem`       VARCHAR(255),
  `meta_title`   VARCHAR(160),
  `meta_desc`    VARCHAR(320),
  `ordem`        SMALLINT     NOT NULL DEFAULT 0,
  `ativo`        TINYINT(1)   NOT NULL DEFAULT 1,
  `criado_em`    DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `atualizado_em` DATETIME    NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_subcategoria_slug` (`slug`),
  KEY `fk_subcategoria_categoria` (`categoria_id`),
  CONSTRAINT `fk_subcategoria_categoria`
    FOREIGN KEY (`categoria_id`) REFERENCES `categorias` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Subcategorias de produtos';


-- ============================================================
-- 7. MARCAS
-- Marcas / fornecedores cadastrados
-- ============================================================
CREATE TABLE `marcas` (
  `id`         INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `nome`       VARCHAR(100) NOT NULL,
  `slug`       VARCHAR(120) NOT NULL,
  `logo`       VARCHAR(255),
  `site`       VARCHAR(255),
  `descricao`  TEXT,
  `ativo`      TINYINT(1)   NOT NULL DEFAULT 1,
  `criado_em`  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_marca_slug` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Marcas e fornecedores';


-- ============================================================
-- 8. COLEÇÕES
-- Coleções temáticas (ex: Verão 2025, Noivado, Dia das Mães)
-- ============================================================
CREATE TABLE `colecoes` (
  `id`          INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `nome`        VARCHAR(120) NOT NULL,
  `slug`        VARCHAR(140) NOT NULL,
  `descricao`   TEXT,
  `imagem`      VARCHAR(255),
  `banner`      VARCHAR(255),
  `destaque`    TINYINT(1)   NOT NULL DEFAULT 0,
  `data_inicio` DATE,
  `data_fim`    DATE,
  `meta_title`  VARCHAR(160),
  `meta_desc`   VARCHAR(320),
  `ordem`       SMALLINT     NOT NULL DEFAULT 0,
  `ativo`       TINYINT(1)   NOT NULL DEFAULT 1,
  `criado_em`   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `atualizado_em` DATETIME   NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_colecao_slug` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Coleções temáticas de produtos';


-- ============================================================
-- 9. MATERIAIS
-- Ex: Ouro 18k, Prata 950, Ouro Rose, Platina
-- ============================================================
CREATE TABLE `materiais` (
  `id`       INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `nome`     VARCHAR(80)  NOT NULL,
  `descricao` TEXT,
  `ativo`    TINYINT(1)   NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Materiais dos produtos (ouro, prata, etc.)';


-- ============================================================
-- 10. PEDRAS
-- Ex: Diamante, Esmeralda, Rubi, Safira, Zircônia
-- ============================================================
CREATE TABLE `pedras` (
  `id`       INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `nome`     VARCHAR(80)  NOT NULL,
  `descricao` TEXT,
  `ativo`    TINYINT(1)   NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Pedras preciosas utilizadas nos produtos';


-- ============================================================
-- 11. CORES
-- Ex: Dourado, Prata, Rose Gold, Bicolor
-- ============================================================
CREATE TABLE `cores` (
  `id`         INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `nome`       VARCHAR(60)  NOT NULL,
  `hex`        CHAR(7)      COMMENT 'Código hexadecimal (#RRGGBB)',
  `ativo`      TINYINT(1)   NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Cores disponíveis nas variações de produtos';


-- ============================================================
-- 12. PRODUTOS
-- Catálogo principal
-- ============================================================
CREATE TABLE `produtos` (
  `id`              INT UNSIGNED  NOT NULL AUTO_INCREMENT,
  `categoria_id`    INT UNSIGNED  NOT NULL,
  `subcategoria_id` INT UNSIGNED,
  `colecao_id`      INT UNSIGNED,
  `marca_id`        INT UNSIGNED,
  `material_id`     INT UNSIGNED,
  `pedra_id`        INT UNSIGNED,
  `nome`            VARCHAR(200)  NOT NULL,
  `slug`            VARCHAR(220)  NOT NULL,
  `sku`             VARCHAR(60)   NOT NULL COMMENT 'Código único do produto',
  `descricao_curta` VARCHAR(500),
  `descricao`       LONGTEXT,
  `preco`           DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  `preco_de`        DECIMAL(10,2)           COMMENT 'Preço original (riscado)',
  `peso_gramas`     DECIMAL(8,2)            COMMENT 'Peso do produto em gramas',
  `dimensoes`       VARCHAR(100)            COMMENT 'Ex: 18x2x0.5 cm',
  `garantia_meses`  TINYINT UNSIGNED        DEFAULT 12,
  `certificado`     TINYINT(1)   NOT NULL DEFAULT 0 COMMENT 'Possui certificado de autenticidade',
  `personalizavel`  TINYINT(1)   NOT NULL DEFAULT 0,
  `lancamento`      TINYINT(1)   NOT NULL DEFAULT 0,
  `mais_vendido`    TINYINT(1)   NOT NULL DEFAULT 0,
  `exclusivo`       TINYINT(1)   NOT NULL DEFAULT 0,
  `destaque_home`   TINYINT(1)   NOT NULL DEFAULT 0,
  `meta_title`      VARCHAR(160),
  `meta_desc`       VARCHAR(320),
  `tags`            VARCHAR(500)            COMMENT 'Tags separadas por vírgula para busca',
  `views`           INT UNSIGNED NOT NULL DEFAULT 0,
  `nota_media`      DECIMAL(2,1) NOT NULL DEFAULT 0.0,
  `total_avaliacoes` INT UNSIGNED NOT NULL DEFAULT 0,
  `ativo`           TINYINT(1)   NOT NULL DEFAULT 1,
  `criado_em`       DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `atualizado_em`   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_produto_slug` (`slug`),
  UNIQUE KEY `uq_produto_sku`  (`sku`),
  KEY `fk_produto_categoria`    (`categoria_id`),
  KEY `fk_produto_subcategoria` (`subcategoria_id`),
  KEY `fk_produto_colecao`      (`colecao_id`),
  KEY `fk_produto_marca`        (`marca_id`),
  KEY `fk_produto_material`     (`material_id`),
  KEY `fk_produto_pedra`        (`pedra_id`),
  KEY `idx_produto_preco`       (`preco`),
  KEY `idx_produto_nota`        (`nota_media`),
  CONSTRAINT `fk_produto_categoria`
    FOREIGN KEY (`categoria_id`)    REFERENCES `categorias`    (`id`),
  CONSTRAINT `fk_produto_subcategoria`
    FOREIGN KEY (`subcategoria_id`) REFERENCES `subcategorias` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_produto_colecao`
    FOREIGN KEY (`colecao_id`)      REFERENCES `colecoes`      (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_produto_marca`
    FOREIGN KEY (`marca_id`)        REFERENCES `marcas`        (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_produto_material`
    FOREIGN KEY (`material_id`)     REFERENCES `materiais`     (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_produto_pedra`
    FOREIGN KEY (`pedra_id`)        REFERENCES `pedras`        (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Catálogo de produtos LUZDALU';


-- ============================================================
-- 13. PRODUTO IMAGENS
-- Múltiplas imagens por produto
-- ============================================================
CREATE TABLE `produto_imagens` (
  `id`          INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `produto_id`  INT UNSIGNED NOT NULL,
  `arquivo`     VARCHAR(255) NOT NULL,
  `alt`         VARCHAR(200),
  `principal`   TINYINT(1)   NOT NULL DEFAULT 0,
  `ordem`       TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `criado_em`   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_img_produto` (`produto_id`),
  CONSTRAINT `fk_img_produto`
    FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Galeria de imagens dos produtos';


-- ============================================================
-- 14. PRODUTO VARIAÇÕES
-- Ex: Tamanho 12, 14, 16 / Cor Dourado, Rose Gold
-- ============================================================
CREATE TABLE `produto_variacoes` (
  `id`          INT UNSIGNED  NOT NULL AUTO_INCREMENT,
  `produto_id`  INT UNSIGNED  NOT NULL,
  `cor_id`      INT UNSIGNED,
  `tamanho`     VARCHAR(20)             COMMENT 'Aro/número',
  `sku`         VARCHAR(80),
  `preco_adicional` DECIMAL(8,2) NOT NULL DEFAULT 0.00 COMMENT 'Acréscimo sobre preço base',
  `ativo`       TINYINT(1)    NOT NULL DEFAULT 1,
  `criado_em`   DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_var_produto` (`produto_id`),
  KEY `fk_var_cor`     (`cor_id`),
  CONSTRAINT `fk_var_produto`
    FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_var_cor`
    FOREIGN KEY (`cor_id`) REFERENCES `cores` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Variações de tamanho e cor por produto';


-- ============================================================
-- 15. ESTOQUE
-- Controle de estoque por produto/variação
-- ============================================================
CREATE TABLE `estoque` (
  `id`           INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `produto_id`   INT UNSIGNED NOT NULL,
  `variacao_id`  INT UNSIGNED             COMMENT 'NULL = produto sem variação',
  `quantidade`   INT          NOT NULL DEFAULT 0,
  `reservado`    INT          NOT NULL DEFAULT 0 COMMENT 'Qtd em pedidos não finalizados',
  `minimo_alerta` INT         NOT NULL DEFAULT 3 COMMENT 'Alerta quando atingir esse mínimo',
  `atualizado_em` DATETIME    NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_estoque_produto_variacao` (`produto_id`, `variacao_id`),
  KEY `fk_estoque_produto`  (`produto_id`),
  KEY `fk_estoque_variacao` (`variacao_id`),
  CONSTRAINT `fk_estoque_produto`
    FOREIGN KEY (`produto_id`)  REFERENCES `produtos`           (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_estoque_variacao`
    FOREIGN KEY (`variacao_id`) REFERENCES `produto_variacoes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Posição atual de estoque';


-- ============================================================
-- 16. ESTOQUE MOVIMENTOS
-- Histórico de todas as movimentações
-- ============================================================
CREATE TABLE `estoque_movimentos` (
  `id`           INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `produto_id`   INT UNSIGNED NOT NULL,
  `variacao_id`  INT UNSIGNED,
  `admin_id`     INT UNSIGNED,
  `pedido_id`    INT UNSIGNED             COMMENT 'Preenchido quando originado por pedido',
  `tipo`         ENUM('entrada','saida','ajuste','reserva','liberacao') NOT NULL,
  `quantidade`   INT          NOT NULL,
  `observacao`   VARCHAR(500),
  `criado_em`    DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_mov_produto`  (`produto_id`),
  KEY `fk_mov_variacao` (`variacao_id`),
  KEY `fk_mov_admin`    (`admin_id`),
  KEY `idx_mov_tipo`    (`tipo`),
  CONSTRAINT `fk_mov_produto`
    FOREIGN KEY (`produto_id`)  REFERENCES `produtos`           (`id`),
  CONSTRAINT `fk_mov_variacao`
    FOREIGN KEY (`variacao_id`) REFERENCES `produto_variacoes` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_mov_admin`
    FOREIGN KEY (`admin_id`)    REFERENCES `administradores`   (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Histórico de movimentações de estoque';


-- ============================================================
-- 17. CUPONS
-- Cupons de desconto
-- ============================================================
CREATE TABLE `cupons` (
  `id`                INT UNSIGNED  NOT NULL AUTO_INCREMENT,
  `codigo`            VARCHAR(40)   NOT NULL,
  `descricao`         VARCHAR(200),
  `tipo`              ENUM('percentual','fixo','frete_gratis') NOT NULL,
  `valor`             DECIMAL(8,2)  NOT NULL DEFAULT 0.00 COMMENT 'Percentual ou valor fixo',
  `pedido_minimo`     DECIMAL(10,2)           DEFAULT NULL COMMENT 'Valor mínimo do pedido',
  `max_desconto`      DECIMAL(10,2)           DEFAULT NULL COMMENT 'Teto máximo de desconto',
  `uso_maximo`        INT           DEFAULT NULL COMMENT 'NULL = ilimitado',
  `uso_por_cliente`   TINYINT       NOT NULL DEFAULT 1,
  `total_usado`       INT           NOT NULL DEFAULT 0,
  `data_inicio`       DATETIME,
  `data_fim`          DATETIME,
  `aplica_categorias` JSON          COMMENT 'Array de IDs de categorias, NULL = todos',
  `aplica_produtos`   JSON          COMMENT 'Array de IDs de produtos, NULL = todos',
  `ativo`             TINYINT(1)    NOT NULL DEFAULT 1,
  `criado_em`         DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `atualizado_em`     DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_cupom_codigo` (`codigo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Cupons de desconto';


-- ============================================================
-- 18. FORMAS DE PAGAMENTO
-- Métodos aceitos na loja
-- ============================================================
CREATE TABLE `formas_pagamento` (
  `id`          INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `nome`        VARCHAR(80)  NOT NULL,
  `slug`        VARCHAR(80)  NOT NULL,
  `descricao`   VARCHAR(300),
  `icone`       VARCHAR(255),
  `parcelas_max` TINYINT    NOT NULL DEFAULT 1,
  `juros_perc`  DECIMAL(5,2) NOT NULL DEFAULT 0.00 COMMENT 'Juros por parcela',
  `ativo`       TINYINT(1)   NOT NULL DEFAULT 1,
  `ordem`       SMALLINT     NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_pagamento_slug` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Formas de pagamento aceitas';


-- ============================================================
-- 19. FORMAS DE ENVIO
-- Opções de entrega
-- ============================================================
CREATE TABLE `formas_envio` (
  `id`          INT UNSIGNED  NOT NULL AUTO_INCREMENT,
  `nome`        VARCHAR(80)   NOT NULL,
  `slug`        VARCHAR(80)   NOT NULL,
  `descricao`   VARCHAR(300),
  `icone`       VARCHAR(255),
  `prazo_dias`  TINYINT UNSIGNED NOT NULL DEFAULT 7 COMMENT 'Prazo base em dias úteis',
  `preco_fixo`  DECIMAL(8,2)  DEFAULT NULL COMMENT 'NULL = calculado via API',
  `gratis_acima` DECIMAL(10,2) DEFAULT NULL COMMENT 'Frete grátis acima deste valor',
  `ativo`       TINYINT(1)    NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_envio_slug` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Formas de envio disponíveis';


-- ============================================================
-- 20. PEDIDOS
-- Cabeçalho de cada pedido
-- ============================================================
CREATE TABLE `pedidos` (
  `id`               INT UNSIGNED  NOT NULL AUTO_INCREMENT,
  `cliente_id`       INT UNSIGNED  NOT NULL,
  `endereco_id`      INT UNSIGNED  NOT NULL,
  `forma_pagamento_id` INT UNSIGNED NOT NULL,
  `forma_envio_id`   INT UNSIGNED  NOT NULL,
  `cupom_id`         INT UNSIGNED              DEFAULT NULL,
  `codigo`           VARCHAR(20)   NOT NULL COMMENT 'Código legível ex: LUZ-2025-00001',
  `status`           ENUM(
                       'aguardando_pagamento',
                       'pagamento_confirmado',
                       'em_preparacao',
                       'enviado',
                       'entregue',
                       'cancelado',
                       'reembolsado'
                     ) NOT NULL DEFAULT 'aguardando_pagamento',
  `subtotal`         DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  `desconto_cupom`   DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  `frete`            DECIMAL(8,2)  NOT NULL DEFAULT 0.00,
  `total`            DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  `parcelas`         TINYINT       NOT NULL DEFAULT 1,
  `total_com_juros`  DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  `rastreio`         VARCHAR(50),
  `previsao_entrega` DATE,
  `observacao_cliente` TEXT,
  `observacao_interna` TEXT,
  `gateway_id`       VARCHAR(120)            COMMENT 'ID da transação no gateway de pagamento',
  `gateway_status`   VARCHAR(80),
  `gateway_dados`    JSON                    COMMENT 'Payload completo do gateway',
  `pago_em`          DATETIME,
  `enviado_em`       DATETIME,
  `entregue_em`      DATETIME,
  `cancelado_em`     DATETIME,
  `criado_em`        DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `atualizado_em`    DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_pedido_codigo` (`codigo`),
  KEY `fk_pedido_cliente`   (`cliente_id`),
  KEY `fk_pedido_endereco`  (`endereco_id`),
  KEY `fk_pedido_pagamento` (`forma_pagamento_id`),
  KEY `fk_pedido_envio`     (`forma_envio_id`),
  KEY `fk_pedido_cupom`     (`cupom_id`),
  KEY `idx_pedido_status`   (`status`),
  KEY `idx_pedido_criado`   (`criado_em`),
  CONSTRAINT `fk_pedido_cliente`
    FOREIGN KEY (`cliente_id`)         REFERENCES `clientes`         (`id`),
  CONSTRAINT `fk_pedido_endereco`
    FOREIGN KEY (`endereco_id`)        REFERENCES `enderecos`        (`id`),
  CONSTRAINT `fk_pedido_pagamento`
    FOREIGN KEY (`forma_pagamento_id`) REFERENCES `formas_pagamento` (`id`),
  CONSTRAINT `fk_pedido_envio`
    FOREIGN KEY (`forma_envio_id`)     REFERENCES `formas_envio`     (`id`),
  CONSTRAINT `fk_pedido_cupom`
    FOREIGN KEY (`cupom_id`)           REFERENCES `cupons`           (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Pedidos realizados na loja';


-- ============================================================
-- 21. PEDIDO ITENS
-- Produtos de cada pedido (snapshot do preço)
-- ============================================================
CREATE TABLE `pedido_itens` (
  `id`           INT UNSIGNED  NOT NULL AUTO_INCREMENT,
  `pedido_id`    INT UNSIGNED  NOT NULL,
  `produto_id`   INT UNSIGNED  NOT NULL,
  `variacao_id`  INT UNSIGNED              DEFAULT NULL,
  `nome`         VARCHAR(200)  NOT NULL COMMENT 'Nome do produto no momento da compra',
  `sku`          VARCHAR(80)   NOT NULL,
  `imagem`       VARCHAR(255),
  `tamanho`      VARCHAR(20),
  `cor`          VARCHAR(60),
  `quantidade`   SMALLINT      NOT NULL DEFAULT 1,
  `preco_unit`   DECIMAL(10,2) NOT NULL COMMENT 'Preço unitário no momento da compra',
  `subtotal`     DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_item_pedido`   (`pedido_id`),
  KEY `fk_item_produto`  (`produto_id`),
  KEY `fk_item_variacao` (`variacao_id`),
  CONSTRAINT `fk_item_pedido`
    FOREIGN KEY (`pedido_id`)   REFERENCES `pedidos`           (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_item_produto`
    FOREIGN KEY (`produto_id`)  REFERENCES `produtos`          (`id`),
  CONSTRAINT `fk_item_variacao`
    FOREIGN KEY (`variacao_id`) REFERENCES `produto_variacoes` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Itens de cada pedido';


-- ============================================================
-- 22. CARRINHO
-- Itens adicionados mas ainda não convertidos em pedido
-- ============================================================
CREATE TABLE `carrinho` (
  `id`          INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `cliente_id`  INT UNSIGNED             COMMENT 'NULL = visitante (usar session_token)',
  `session_token` VARCHAR(80)            COMMENT 'Token de sessão para não logados',
  `produto_id`  INT UNSIGNED NOT NULL,
  `variacao_id` INT UNSIGNED             DEFAULT NULL,
  `quantidade`  SMALLINT     NOT NULL DEFAULT 1,
  `criado_em`   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `atualizado_em` DATETIME   NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_carrinho_cliente`  (`cliente_id`),
  KEY `fk_carrinho_produto`  (`produto_id`),
  KEY `fk_carrinho_variacao` (`variacao_id`),
  KEY `idx_carrinho_session` (`session_token`),
  CONSTRAINT `fk_carrinho_cliente`
    FOREIGN KEY (`cliente_id`)  REFERENCES `clientes`           (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_carrinho_produto`
    FOREIGN KEY (`produto_id`)  REFERENCES `produtos`           (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_carrinho_variacao`
    FOREIGN KEY (`variacao_id`) REFERENCES `produto_variacoes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Carrinho de compras (logado e visitante)';


-- ============================================================
-- 23. FAVORITOS
-- Lista de desejos do cliente
-- ============================================================
CREATE TABLE `favoritos` (
  `id`          INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `cliente_id`  INT UNSIGNED NOT NULL,
  `produto_id`  INT UNSIGNED NOT NULL,
  `criado_em`   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_favorito` (`cliente_id`, `produto_id`),
  KEY `fk_fav_cliente` (`cliente_id`),
  KEY `fk_fav_produto` (`produto_id`),
  CONSTRAINT `fk_fav_cliente`
    FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_fav_produto`
    FOREIGN KEY (`produto_id`) REFERENCES `produtos`  (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Lista de desejos dos clientes';


-- ============================================================
-- 24. AVALIAÇÕES
-- Reviews de produtos pelos clientes
-- ============================================================
CREATE TABLE `avaliacoes` (
  `id`          INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `produto_id`  INT UNSIGNED NOT NULL,
  `cliente_id`  INT UNSIGNED NOT NULL,
  `pedido_id`   INT UNSIGNED             COMMENT 'Garante que o cliente comprou o produto',
  `nota`        TINYINT UNSIGNED NOT NULL COMMENT '1 a 5 estrelas',
  `titulo`      VARCHAR(200),
  `comentario`  TEXT,
  `aprovado`    TINYINT(1)   NOT NULL DEFAULT 0,
  `criado_em`   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_avaliacao` (`produto_id`, `cliente_id`, `pedido_id`),
  KEY `fk_av_produto`  (`produto_id`),
  KEY `fk_av_cliente`  (`cliente_id`),
  KEY `fk_av_pedido`   (`pedido_id`),
  CONSTRAINT `fk_av_produto`
    FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_av_cliente`
    FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_av_pedido`
    FOREIGN KEY (`pedido_id`)  REFERENCES `pedidos`  (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Avaliações e reviews dos produtos';


-- ============================================================
-- 25. BANNERS
-- Banners do Hero e seções da Home
-- ============================================================
CREATE TABLE `banners` (
  `id`          INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `titulo`      VARCHAR(200) NOT NULL,
  `subtitulo`   VARCHAR(300),
  `imagem_desk` VARCHAR(255) NOT NULL COMMENT 'Imagem desktop (1920x800px)',
  `imagem_mob`  VARCHAR(255)           COMMENT 'Imagem mobile (768x600px)',
  `alt`         VARCHAR(200),
  `url_destino` VARCHAR(500),
  `botao_texto` VARCHAR(60),
  `posicao`     VARCHAR(60)  NOT NULL DEFAULT 'hero' COMMENT 'hero, meio, rodape',
  `ordem`       SMALLINT     NOT NULL DEFAULT 0,
  `data_inicio` DATETIME,
  `data_fim`    DATETIME,
  `ativo`       TINYINT(1)   NOT NULL DEFAULT 1,
  `criado_em`   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `atualizado_em` DATETIME   NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Banners do site (hero, seções, campanhas)';


-- ============================================================
-- 26. NEWSLETTER
-- Assinantes da newsletter
-- ============================================================
CREATE TABLE `newsletter` (
  `id`         INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `email`      VARCHAR(180) NOT NULL,
  `nome`       VARCHAR(120),
  `token`      VARCHAR(80)            COMMENT 'Para descadastro e confirmação',
  `confirmado` TINYINT(1)   NOT NULL DEFAULT 0,
  `ativo`      TINYINT(1)   NOT NULL DEFAULT 1,
  `criado_em`  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_newsletter_email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Assinantes da newsletter';


-- ============================================================
-- 27. CONFIGURAÇÕES
-- Configurações gerais do sistema (CMS)
-- ============================================================
CREATE TABLE `configuracoes` (
  `id`        INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `chave`     VARCHAR(100) NOT NULL,
  `valor`     LONGTEXT,
  `grupo`     VARCHAR(60)  NOT NULL DEFAULT 'geral' COMMENT 'geral, seo, email, pagamento, envio, social',
  `tipo`      ENUM('texto','numero','booleano','json','html','imagem') NOT NULL DEFAULT 'texto',
  `descricao` VARCHAR(300),
  `editavel`  TINYINT(1)   NOT NULL DEFAULT 1,
  `atualizado_em` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_config_chave` (`chave`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Configurações gerais da loja';


-- ============================================================
-- 28. PÁGINAS CMS
-- Páginas institucionais editáveis (Sobre, FAQ, Política…)
-- ============================================================
CREATE TABLE `paginas` (
  `id`           INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `titulo`       VARCHAR(200) NOT NULL,
  `slug`         VARCHAR(220) NOT NULL,
  `conteudo`     LONGTEXT,
  `meta_title`   VARCHAR(160),
  `meta_desc`    VARCHAR(320),
  `publicado`    TINYINT(1)   NOT NULL DEFAULT 1,
  `criado_em`    DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `atualizado_em` DATETIME    NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_pagina_slug` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Páginas institucionais editáveis via CMS';


-- ============================================================
-- 29. LOGS
-- Log de ações administrativas e do sistema
-- ============================================================
CREATE TABLE `logs` (
  `id`          BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `admin_id`    INT UNSIGNED               DEFAULT NULL,
  `cliente_id`  INT UNSIGNED               DEFAULT NULL,
  `acao`        VARCHAR(120)   NOT NULL,
  `descricao`   TEXT,
  `tabela`      VARCHAR(80),
  `registro_id` INT UNSIGNED               DEFAULT NULL,
  `ip`          VARCHAR(45),
  `user_agent`  VARCHAR(300),
  `criado_em`   DATETIME       NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_log_admin`   (`admin_id`),
  KEY `fk_log_cliente` (`cliente_id`),
  KEY `idx_log_acao`   (`acao`),
  KEY `idx_log_tabela` (`tabela`),
  CONSTRAINT `fk_log_admin`
    FOREIGN KEY (`admin_id`)   REFERENCES `administradores` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_log_cliente`
    FOREIGN KEY (`cliente_id`) REFERENCES `clientes`        (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Log de ações do sistema';


-- ============================================================
-- 30. PEDIDO STATUS HISTÓRICO
-- Rastreio de mudanças de status de cada pedido
-- ============================================================
CREATE TABLE `pedido_status_historico` (
  `id`         INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `pedido_id`  INT UNSIGNED NOT NULL,
  `admin_id`   INT UNSIGNED             DEFAULT NULL,
  `status`     VARCHAR(60)  NOT NULL,
  `observacao` VARCHAR(500),
  `criado_em`  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_hist_pedido` (`pedido_id`),
  KEY `fk_hist_admin`  (`admin_id`),
  CONSTRAINT `fk_hist_pedido`
    FOREIGN KEY (`pedido_id`) REFERENCES `pedidos`          (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_hist_admin`
    FOREIGN KEY (`admin_id`)  REFERENCES `administradores` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Histórico de status dos pedidos';


-- ============================================================
-- 31. CUPOM USOS
-- Controle de quem usou cada cupom
-- ============================================================
CREATE TABLE `cupom_usos` (
  `id`         INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `cupom_id`   INT UNSIGNED NOT NULL,
  `cliente_id` INT UNSIGNED NOT NULL,
  `pedido_id`  INT UNSIGNED NOT NULL,
  `desconto`   DECIMAL(10,2) NOT NULL,
  `usado_em`   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_uso_cupom`   (`cupom_id`),
  KEY `fk_uso_cliente` (`cliente_id`),
  KEY `fk_uso_pedido`  (`pedido_id`),
  CONSTRAINT `fk_uso_cupom`
    FOREIGN KEY (`cupom_id`)   REFERENCES `cupons`   (`id`),
  CONSTRAINT `fk_uso_cliente`
    FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`),
  CONSTRAINT `fk_uso_pedido`
    FOREIGN KEY (`pedido_id`)  REFERENCES `pedidos`  (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Registro de uso de cupons por cliente/pedido';


-- ============================================================
-- DADOS INICIAIS (SEED)
-- ============================================================

-- Permissão padrão: Administrador Master
INSERT INTO `permissoes` (`nome`, `descricao`, `recursos`) VALUES
('Administrador', 'Acesso total ao sistema', '["*"]'),
('Gerente', 'Gerencia produtos, pedidos e clientes', '["produtos","pedidos","clientes","estoque","relatorios"]'),
('Atendente', 'Visualiza pedidos e atende clientes', '["pedidos","clientes"]');

-- Admin master padrão (senha: Luzdalu@2024 — TROQUE IMEDIATAMENTE)
INSERT INTO `administradores` (`permissao_id`, `nome`, `email`, `senha_hash`) VALUES
(1, 'Administrador', 'admin@luzdalu.com.br',
 '$2y$12$hashed_placeholder_troque_esta_senha_imediatamente');

-- Materiais principais
INSERT INTO `materiais` (`nome`, `descricao`) VALUES
('Ouro 18k', 'Ouro amarelo 18 quilates — 750 milésimos'),
('Ouro Rose 18k', 'Ouro rosé 18 quilates com banho cobre'),
('Ouro Branco 18k', 'Ouro branco 18 quilates com ródio'),
('Prata 950', 'Prata de lei 950 milésimos'),
('Prata 925 (Sterling)', 'Prata sterling 925 milésimos'),
('Platina', 'Platina pura — máxima durabilidade');

-- Pedras principais
INSERT INTO `pedras` (`nome`) VALUES
('Diamante'),
('Zircônia Cúbica'),
('Esmeralda'),
('Rubi'),
('Safira'),
('Topázio Azul'),
('Ametista'),
('Água Marinha'),
('Pérola'),
('Sem Pedra');

-- Cores
INSERT INTO `cores` (`nome`, `hex`) VALUES
('Dourado', '#C9A84C'),
('Rose Gold', '#B76E79'),
('Prata', '#C0C0C0'),
('Ouro Branco', '#F5F5F0'),
('Bicolor', NULL);

-- Categorias principais
INSERT INTO `categorias` (`nome`, `slug`, `descricao`, `ordem`) VALUES
('Anéis',      'aneis',     'Anéis exclusivos em ouro e prata',         1),
('Colares',    'colares',   'Colares e correntes para todas as ocasiões', 2),
('Pulseiras',  'pulseiras', 'Pulseiras delicadas e sofisticadas',        3),
('Brincos',    'brincos',   'Brincos elegantes do dia a dia ao luxo',    4),
('Alianças',   'aliancas',  'Alianças de casamento e noivado',           5),
('Coleções',   'colecoes',  'Nossas coleções exclusivas',                6);

-- Formas de pagamento (preparadas para integração)
INSERT INTO `formas_pagamento` (`nome`, `slug`, `descricao`, `parcelas_max`, `ordem`) VALUES
('PIX',                'pix',          'Pagamento instantâneo via PIX — aprovação imediata', 1, 1),
('Cartão de Crédito',  'cartao',       'Até 12x no cartão de crédito',                       12, 2),
('Cartão de Débito',   'debito',       'Pagamento à vista no débito',                         1, 3),
('Boleto Bancário',    'boleto',       'Vencimento em 3 dias úteis',                          1, 4);

-- Formas de envio (preparadas para integração)
INSERT INTO `formas_envio` (`nome`, `slug`, `descricao`, `prazo_dias`, `gratis_acima`) VALUES
('PAC Correios',        'pac',          'Entrega econômica via Correios', 12, 500.00),
('SEDEX Correios',      'sedex',        'Entrega expressa via Correios',   5, NULL),
('Melhor Envio',        'melhor-envio', 'Calculado via Melhor Envio',      7, 300.00),
('Retirada na Loja',   'retirada',     'Retire pessoalmente na loja',      0, NULL);

-- Configurações iniciais
INSERT INTO `configuracoes` (`chave`, `valor`, `grupo`, `tipo`, `descricao`) VALUES
('nome_loja',            'LUZDALU Jóias',              'geral', 'texto',  'Nome da loja'),
('tagline',              'Luxo que transforma',         'geral', 'texto',  'Slogan da loja'),
('email_contato',        'contato@luzdalu.com.br',     'geral', 'texto',  'E-mail de contato'),
('telefone',             '',                            'geral', 'texto',  'Telefone principal'),
('whatsapp',             '',                            'geral', 'texto',  'WhatsApp (ex: 5511999999999)'),
('cnpj',                 '',                            'geral', 'texto',  'CNPJ da empresa'),
('endereco_loja',        '',                            'geral', 'texto',  'Endereço físico'),
('cor_primaria',         '#4A4430',                    'geral', 'texto',  'Cor primária da identidade'),
('cor_dourado',          '#C9A84C',                    'geral', 'texto',  'Cor dourado/destaque'),
('instagram',            '',                            'social','texto',  'URL Instagram'),
('facebook',             '',                            'social','texto',  'URL Facebook'),
('pinterest',            '',                            'social','texto',  'URL Pinterest'),
('frete_gratis_acima',   '500',                        'envio', 'numero', 'Frete grátis acima de R$'),
('prazo_preparacao_dias','2',                           'envio', 'numero', 'Dias de preparação do pedido'),
('email_smtp_host',      '',                            'email', 'texto',  'Host SMTP para envio de e-mails'),
('email_smtp_porta',     '587',                        'email', 'numero', 'Porta SMTP'),
('email_smtp_usuario',   '',                            'email', 'texto',  'Usuário SMTP'),
('email_smtp_senha',     '',                            'email', 'texto',  'Senha SMTP'),
('meta_title_home',      'LUZDALU Jóias — Joalheria Premium | Luxo e Sofisticação', 'seo', 'texto', 'Meta title da Home'),
('meta_desc_home',       'Descubra joias exclusivas em ouro e prata. Elegância e sofisticação em cada peça LUZDALU.', 'seo', 'texto', 'Meta description da Home'),
('google_analytics',     '',                            'seo',  'texto',  'ID Google Analytics (G-XXXXXXXX)'),
('mercadopago_token',    '',                            'pagamento','texto','Token público Mercado Pago');

-- Páginas CMS iniciais
INSERT INTO `paginas` (`titulo`, `slug`, `conteudo`) VALUES
('Sobre Nós',              'sobre-nos',              '<p>Conteúdo a preencher.</p>'),
('Política de Privacidade','politica-de-privacidade','<p>Conteúdo a preencher.</p>'),
('Termos de Uso',          'termos-de-uso',          '<p>Conteúdo a preencher.</p>'),
('Trocas e Devoluções',    'trocas-e-devolucoes',    '<p>Conteúdo a preencher.</p>'),
('FAQ',                    'faq',                    '<p>Conteúdo a preencher.</p>'),
('Cuidados com as Joias',  'cuidados',               '<p>Conteúdo a preencher.</p>');


-- ============================================================
-- VIEWS ÚTEIS PARA CONSULTAS FREQUENTES
-- ============================================================

-- Produtos com estoque e informações de categoria
CREATE OR REPLACE VIEW `v_produtos_estoque` AS
SELECT
  p.id,
  p.nome,
  p.slug,
  p.sku,
  p.preco,
  p.preco_de,
  p.nota_media,
  p.total_avaliacoes,
  p.lancamento,
  p.mais_vendido,
  p.exclusivo,
  p.destaque_home,
  p.ativo,
  c.nome  AS categoria,
  c.slug  AS categoria_slug,
  sc.nome AS subcategoria,
  m.nome  AS material,
  e.quantidade AS estoque_total,
  (e.quantidade - e.reservado) AS estoque_disponivel,
  pi.arquivo AS imagem_principal
FROM produtos p
INNER JOIN categorias c       ON c.id = p.categoria_id
LEFT  JOIN subcategorias sc   ON sc.id = p.subcategoria_id
LEFT  JOIN materiais m        ON m.id  = p.material_id
LEFT  JOIN estoque e          ON e.produto_id = p.id AND e.variacao_id IS NULL
LEFT  JOIN produto_imagens pi ON pi.produto_id = p.id AND pi.principal = 1;

-- Resumo de pedidos por cliente
CREATE OR REPLACE VIEW `v_pedidos_resumo` AS
SELECT
  p.id,
  p.codigo,
  p.status,
  p.total,
  p.criado_em,
  p.pago_em,
  p.enviado_em,
  p.rastreio,
  CONCAT(c.nome, ' ', c.sobrenome) AS cliente_nome,
  c.email AS cliente_email,
  fe.nome AS forma_envio,
  fp.nome AS forma_pagamento,
  COUNT(pi.id) AS total_itens
FROM pedidos p
INNER JOIN clientes c         ON c.id  = p.cliente_id
INNER JOIN formas_envio fe    ON fe.id = p.forma_envio_id
INNER JOIN formas_pagamento fp ON fp.id = p.forma_pagamento_id
LEFT  JOIN pedido_itens pi    ON pi.pedido_id = p.id
GROUP BY p.id;


SET FOREIGN_KEY_CHECKS = 1;

-- ============================================================
-- FIM DO BANCO DE DADOS LUZDALU JÓIAS — ETAPA 2
-- ============================================================