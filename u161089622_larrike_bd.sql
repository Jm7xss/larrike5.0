-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Tempo de geração: 03/03/2026 às 15:00
-- Versão do servidor: 11.8.3-MariaDB-log
-- Versão do PHP: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `u161089622_larrike_bd`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `admin_sessoes`
--

CREATE TABLE `admin_sessoes` (
  `id` int(11) NOT NULL,
  `funcionario_id` int(11) NOT NULL,
  `token` varchar(64) NOT NULL,
  `expires_at` datetime NOT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `admin_sessoes`
--

INSERT INTO `admin_sessoes` (`id`, `funcionario_id`, `token`, `expires_at`, `criado_em`) VALUES
(21, 2, '137dcefbcddb6475c7099772716003105ebb553715e825f37b46daaac4b274fe', '2026-03-03 04:18:03', '2026-03-02 16:18:03'),
(22, 3, 'a06f8369d24c1413d7497c7c1068f07b221205a30a05d8a921e5fbdeb5764139', '2026-03-03 04:21:38', '2026-03-02 16:21:38'),
(23, 1, 'e59c6e2deac56c210c9f28392a4daaad64a887299d9716259b1385669b085da0', '2026-03-03 04:29:56', '2026-03-02 16:29:56'),
(24, 1, '49915c2c95acf7d965c3e44d243a12d757737a293af6f0d767147fd1f7d73c2f', '2026-03-03 04:52:46', '2026-03-02 16:52:46'),
(25, 1, '409415a8e4a8e711d745abe6f6ff0b86f1908c32491c58f7fdfdf655c09e0ec2', '2026-03-03 05:02:49', '2026-03-02 17:02:49'),
(26, 2, '04129a6055e1f438c69eef9f68b78960fd8fa9e0cfabb807d40cfdfb948a0c1e', '2026-03-03 05:35:59', '2026-03-02 17:35:59'),
(27, 3, 'e5ef9f9b7a380c765927bb175f00c35f3acf0d198b4596fbfa8d02dd069fae31', '2026-03-03 06:06:38', '2026-03-02 18:06:38'),
(28, 4, '29380940e21fb1831ca571ddd4a6769800b66afa448d11eb20b7ca9f88bba310', '2026-03-03 06:19:01', '2026-03-02 18:19:01'),
(29, 3, '2b0c3443156add224a7d242dfff7656f4800f188c44803ee2699725239ebcff4', '2026-03-03 07:11:15', '2026-03-02 19:11:15'),
(30, 2, '8e3a74b3a39a4b7894de9b252d07dabf00b608039cb7ec126829f67e766f3bdf', '2026-03-03 07:49:27', '2026-03-02 19:49:27');

-- --------------------------------------------------------

--
-- Estrutura para tabela `bairros`
--

CREATE TABLE `bairros` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `taxa` decimal(8,2) NOT NULL DEFAULT 0.00,
  `ativo` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `bairros`
--

INSERT INTO `bairros` (`id`, `nome`, `taxa`, `ativo`, `created_at`) VALUES
(1, 'Centro', 0.00, 0, '2026-02-14 20:20:49'),
(2, 'Bairro Norte', 5.00, 0, '2026-02-14 20:20:49'),
(3, 'Bairro Sul', 5.00, 0, '2026-02-14 20:20:49'),
(4, 'Bairro Leste', 8.00, 0, '2026-02-14 20:20:49'),
(5, 'Bairro Oeste', 8.00, 0, '2026-02-14 20:20:49'),
(6, 'Zona Rural', 15.00, 0, '2026-02-14 20:20:49'),
(7, 'Esmeralda', 0.00, 0, '2026-02-14 20:26:30'),
(8, 'Centro', 0.00, 0, '2026-02-17 17:55:42'),
(9, 'Bairro Norte', 5.00, 0, '2026-02-17 17:55:42'),
(10, 'Bairro Sul', 5.00, 0, '2026-02-17 17:55:42'),
(11, 'Bairro Leste', 8.00, 0, '2026-02-17 17:55:42'),
(12, 'Bairro Oeste', 8.00, 0, '2026-02-17 17:55:42'),
(13, 'Zona Rural', 15.00, 0, '2026-02-17 17:55:42'),
(14, 'Outro', 0.00, 0, '2026-02-20 01:42:58'),
(15, 'Viamopolis', 3.00, 0, '2026-02-20 02:36:14'),
(16, 'Viamopolis', 3.00, 0, '2026-02-20 02:36:56'),
(17, 'Viamopolis', 3.00, 1, '2026-02-20 02:37:39'),
(18, 'São Lucas', 2.00, 1, '2026-02-20 02:37:58'),
(19, 'Esmeralda', 3.00, 1, '2026-02-20 02:38:18'),
(20, 'São Tomé', 3.00, 0, '2026-02-20 02:39:12'),
(21, 'Florescente', 5.00, 1, '2026-02-20 02:39:22'),
(22, 'Centro', 10.00, 1, '2026-02-20 03:15:03'),
(23, 'Tarumã', 12.00, 1, '2026-02-20 03:15:11'),
(24, 'Tarumã', 11.00, 0, '2026-02-20 03:15:16'),
(25, 'Estalagem', 11.00, 1, '2026-02-20 03:15:34'),
(26, 'Fiuza', 14.00, 1, '2026-02-20 03:15:48'),
(27, 'Krahe', 9.00, 1, '2026-02-20 03:16:03'),
(28, 'São Tomé', 4.00, 1, '2026-02-20 03:17:08'),
(29, 'Martinica', 6.00, 1, '2026-02-20 03:18:43'),
(30, 'Augusta', 5.00, 1, '2026-02-20 03:19:39'),
(31, 'Santa Cecília', 8.00, 1, '2026-02-20 03:20:14'),
(32, 'Santa Isabel', 10.00, 1, '2026-02-20 03:20:23'),
(33, 'Lomba do sabão', 7.00, 1, '2026-02-20 03:21:32'),
(34, 'Jari', 7.00, 1, '2026-02-24 15:01:33');

-- --------------------------------------------------------

--
-- Estrutura para tabela `categorias`
--

CREATE TABLE `categorias` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `emoji` varchar(10) DEFAULT '',
  `ordem` int(11) DEFAULT 0,
  `ativo` tinyint(1) DEFAULT 1,
  `criado_em` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `categorias`
--

INSERT INTO `categorias` (`id`, `nome`, `emoji`, `ordem`, `ativo`, `criado_em`) VALUES
(1, 'Bolos', '', 1, 0, '2026-02-18 03:19:16'),
(2, 'Novidades', '', 2, 0, '2026-02-18 03:19:16'),
(3, 'Promoções', '', 3, 0, '2026-02-18 03:19:16'),
(4, 'Bolos', '🎂', 1, 0, '2026-02-18 03:19:23'),
(5, 'Novidades', '✨', 2, 0, '2026-02-18 03:19:23'),
(6, 'Promoções', '🔥', 3, 0, '2026-02-18 03:19:23'),
(7, 'Bolos', '🎂', 1, 0, '2026-02-18 03:22:36'),
(8, 'Novidades', '✨', 2, 0, '2026-02-18 03:22:36'),
(9, 'Promoções', '🔥', 3, 0, '2026-02-18 03:22:36'),
(10, 'Bolos', '🎂', 0, 1, '2026-02-18 03:29:05'),
(11, 'Bolos', '🎂', 1, 0, '2026-02-18 03:47:34'),
(12, 'Novidades', '✨', 2, 0, '2026-02-18 03:47:34'),
(13, 'Promoções', '🔥', 3, 0, '2026-02-18 03:47:34'),
(14, 'Novidades', '🔥', 0, 1, '2026-02-20 01:25:59');

-- --------------------------------------------------------

--
-- Estrutura para tabela `chat_mensagens`
--

CREATE TABLE `chat_mensagens` (
  `id` int(11) NOT NULL,
  `pedido_id` int(11) NOT NULL,
  `autor` enum('cliente','loja') NOT NULL DEFAULT 'cliente',
  `mensagem` text NOT NULL,
  `lida` tinyint(1) DEFAULT 0,
  `criado_em` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `clientes`
--

CREATE TABLE `clientes` (
  `id` int(11) NOT NULL,
  `nome` varchar(200) NOT NULL,
  `email` varchar(200) NOT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `senha_hash` varchar(255) NOT NULL,
  `ativo` tinyint(1) NOT NULL DEFAULT 1,
  `cep` varchar(10) DEFAULT NULL,
  `rua` varchar(200) DEFAULT NULL,
  `numero` varchar(20) DEFAULT NULL,
  `complemento` varchar(100) DEFAULT NULL,
  `bairro_id` int(11) DEFAULT NULL,
  `cidade` varchar(100) DEFAULT NULL,
  `estado` varchar(2) DEFAULT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `clientes`
--

INSERT INTO `clientes` (`id`, `nome`, `email`, `telefone`, `senha_hash`, `ativo`, `cep`, `rua`, `numero`, `complemento`, `bairro_id`, `cidade`, `estado`, `criado_em`) VALUES
(1, 'João Miguel', 'jm9163024@gmail.com', '51990161975', '$2y$10$Z01pd6jMGPDQmg8pdUmtU.1.2KSNEfLNjhMDrpQHituSsMserwVua', 1, '94470-080', 'Princesa isabel', '331', 'Casa', 19, 'Viamão', 'RS', '2026-02-15 00:39:52'),
(2, 'Silence Gay', 's0i4x@icloud.com', '12984392893', '$2y$10$HD2WB/4RMcXSqOr0o1e0vu.vC3pwawUNS5QeqqLr4B42M2oKwtfAm', 0, '15360-011', 'dsadasadsasd', '1050', 'casa', 7, 'dsadsaads', 'SP', '2026-02-17 04:24:01'),
(3, 'Jakakahdh', 'kevin.kncnoronha@gmail.com', '51984551131', '$2y$10$vUJNNXfSdc32NYgw6Z.qMu.vb8bV8BniXydebOUmZA8LgsDApj0iK', 1, '94450-550', 'Rua beco dos Soares', '1231', '', 7, 'Viamao', '', '2026-02-18 04:25:14'),
(4, 'Stefani Ribeiro sanhudo', 'sanhudostefani74@gmail.com', '(51) 98119-2569', '$2y$10$480YRrvxe7iBSesEqfKug.97WLSazWrdonYyUrLQojFENKbnWI5sq', 1, '94470-420', 'Guarujá', '145', 'Casa', 19, 'Viamão', 'RS', '2026-02-20 02:40:09'),
(5, 'Marilian Morais', 'marilianmoraislimacardoso@gmail.com', '41995708987', '$2y$10$71RC2TbkRJI57dCa80ZAG.af4fWQJRzDkXd5C.q3aj7JpI4xqZMaa', 1, '83252-000', 'Rua Dimas Maia', '307', 'Próximo a Escola Graciela, kitnet', 14, 'Paranaguá', 'PR', '2026-02-20 03:17:22'),
(6, 'Lauren', 'teixeiralauren416@gmail.com', '51995464973', '$2y$10$pvBxT00/dLg41gfzOYtvOO77xVdDgGNBbD1QF1l6jFmg.xLot8OJS', 1, '94450-550', 'Beco dos soares', '1231', '', 18, 'Viamão', 'RS', '2026-02-21 17:18:10'),
(7, 'Josiana Oliveira braga', 'josi.olibraga@gmail.com', '51994032185', '$2y$10$H.Pg8RInmpe53i3YHmQv/Ooqs3Xa1RKMs.lc5gcfj.wZj3Z1ICQCi', 1, '94480-775', 'Rua Palermo', '257', 'Empresa', 14, 'Viamao', '', '2026-02-24 14:55:47'),
(8, 'MARISA FERREIRA DOS SANTOS', 'marisadossantos833@gmail.com', '51993499483', '$2y$10$/X6RDu4302a3Lvo4ovjce.nUdpQboatg6YilMUwq.2etf0Uio9JXO', 1, '94470-280', 'São Manoel', '283 casa4', '', 19, 'Viamão', '', '2026-03-01 22:35:27'),
(9, 'Ana Elenice Ribeiro', 'anaeleniceribeiro@gmail.com', '51999587294', '$2y$10$u8AeDnkLk7XtHCF.Vi9qT.EjcSR4VCyZu3wYfXdv80CwfhbpE8glO', 1, '94430-585', 'Rua Cravina', '21', 'Brasil', 26, 'Viamão', 'RS', '2026-03-02 16:37:53'),
(10, 'Daiane Rodrigues', 'profdaianerodrigues@gmail.com', '51983047280', '$2y$10$o032HAs.Le3YMDOLkwxgdeaPRPHFT8cXt78k5jzXAlhDiJPwaDR6q', 1, '94460-260', 'Rod. Victorino José Goulart', '76', 'Sala 2', 28, 'Viamão', 'RS', '2026-03-02 17:02:55');

-- --------------------------------------------------------

--
-- Estrutura para tabela `config`
--

CREATE TABLE `config` (
  `id` int(11) NOT NULL DEFAULT 1,
  `store_open` tinyint(1) NOT NULL DEFAULT 0,
  `banner_text` varchar(500) DEFAULT NULL,
  `mp_token` varchar(300) NOT NULL DEFAULT '',
  `mp_pubkey` varchar(300) NOT NULL DEFAULT '',
  `mp_client_id` varchar(100) NOT NULL DEFAULT '',
  `mp_client_secret` varchar(300) NOT NULL DEFAULT '',
  `mp_pix_key` varchar(200) NOT NULL DEFAULT '',
  `mp_success_url` varchar(300) NOT NULL DEFAULT '',
  `mp_fail_url` varchar(300) NOT NULL DEFAULT '',
  `store_address` varchar(300) DEFAULT '',
  `free_first_order` tinyint(1) DEFAULT 0,
  `logo_url` varchar(500) DEFAULT '',
  `whatsapp_group` varchar(300) DEFAULT '',
  `notification_sound` varchar(20) DEFAULT 'beep',
  `timezone` varchar(50) DEFAULT 'America/Sao_Paulo',
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `config`
--

INSERT INTO `config` (`id`, `store_open`, `banner_text`, `mp_token`, `mp_pubkey`, `mp_client_id`, `mp_client_secret`, `mp_pix_key`, `mp_success_url`, `mp_fail_url`, `store_address`, `free_first_order`, `logo_url`, `whatsapp_group`, `notification_sound`, `timezone`, `updated_at`) VALUES
(1, 1, NULL, 'APP_USR-8508868233643253-021223-7cb7a96a800ad43de26d382b29d19e31-2685647126', 'APP_USR-bdfd5f6c-bc92-4ffe-b5f1-b109e56c6264', '8508868233643253', '', 'c7151c41-288c-4369-b5fa-dbb7186ca543', '', '', '', 0, '', '5551984551131', 'beep', 'America/Sao_Paulo', '2026-02-20 12:48:10');

-- --------------------------------------------------------

--
-- Estrutura para tabela `cupons`
--

CREATE TABLE `cupons` (
  `id` int(11) NOT NULL,
  `codigo` varchar(50) NOT NULL,
  `tipo` enum('percent','fixed','freeship') NOT NULL DEFAULT 'percent',
  `valor` decimal(10,2) DEFAULT NULL,
  `descricao` varchar(300) DEFAULT NULL,
  `ativo` tinyint(1) NOT NULL DEFAULT 1,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp(),
  `usos` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `cupons`
--

INSERT INTO `cupons` (`id`, `codigo`, `tipo`, `valor`, `descricao`, `ativo`, `criado_em`, `usos`) VALUES
(1, 'TESTE', 'fixed', 5.00, '', 0, '2026-02-18 04:29:25', 0),
(2, 'TESTE2', 'percent', 15.00, '', 0, '2026-02-18 04:31:42', 0),
(3, 'SEGUNDOU10', 'percent', 10.00, '', 1, '2026-02-23 17:16:58', 8);

-- --------------------------------------------------------

--
-- Estrutura para tabela `formas_pagamento`
--

CREATE TABLE `formas_pagamento` (
  `id` int(11) NOT NULL,
  `nome` varchar(80) NOT NULL,
  `icone` varchar(10) DEFAULT '',
  `chave` varchar(40) NOT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `ordem` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `formas_pagamento`
--

INSERT INTO `formas_pagamento` (`id`, `nome`, `icone`, `chave`, `ativo`, `ordem`) VALUES
(1, 'PIX', '', 'pix', 1, 1),
(2, 'Dinheiro', '', 'dinheiro', 1, 2),
(3, 'Cartão', '', 'cartao', 1, 3),
(4, 'PIX', '🟢', 'pix', 1, 1),
(5, 'Dinheiro', '💵', 'dinheiro', 1, 2),
(6, 'Cartão', '💳', 'cartao', 1, 3),
(7, 'PIX', '🟢', 'pix', 1, 1),
(8, 'Dinheiro', '💵', 'dinheiro', 1, 2),
(9, 'Cartão', '💳', 'cartao', 1, 3),
(10, 'PIX', '🟢', 'pix', 1, 1),
(11, 'Dinheiro', '💵', 'dinheiro', 1, 2),
(12, 'Cartão', '💳', 'cartao', 1, 3);

-- --------------------------------------------------------

--
-- Estrutura para tabela `funcionarios`
--

CREATE TABLE `funcionarios` (
  `id` int(11) NOT NULL,
  `nome` varchar(200) NOT NULL,
  `email` varchar(200) NOT NULL,
  `senha_hash` varchar(255) NOT NULL,
  `cargo` enum('atendente','gerente','admin') NOT NULL DEFAULT 'atendente',
  `receber_notif` tinyint(1) NOT NULL DEFAULT 1,
  `ativo` tinyint(1) NOT NULL DEFAULT 1,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `funcionarios`
--

INSERT INTO `funcionarios` (`id`, `nome`, `email`, `senha_hash`, `cargo`, `receber_notif`, `ativo`, `criado_em`) VALUES
(1, 'Administrador', 'admin', '$2y$10$JaEUQf3ZNorwB3DV8EnXQegdwxgNW5Adu9/mAHcG9zFEeNyNA/v7W', 'admin', 1, 1, '2026-02-14 20:24:15'),
(2, 'Kevin', 'kevin', '$2y$10$lelnW5OSkcHv0/GCXrYc.OdFvSGm8L/au9/p08WbTUQOWGlZexJM2', 'admin', 1, 1, '2026-02-14 21:40:34'),
(3, 'Rian', 'rian', '$2y$10$PnpPh0Wz.7tkOxjxT71r3uQIDN4J9MlhpHuPAjvBtwxAeZ1QzF2xm', 'admin', 1, 1, '2026-02-14 21:40:46'),
(4, 'Lauren', 'lauren', '$2y$10$LYbloUTWbhl1ZEQbSHVXJu0KoT1Jnbcu46FkubdHbed06pRQCq5cK', 'admin', 1, 1, '2026-02-14 21:40:56');

-- --------------------------------------------------------

--
-- Estrutura para tabela `notificacoes`
--

CREATE TABLE `notificacoes` (
  `id` int(11) NOT NULL,
  `titulo` varchar(200) NOT NULL,
  `mensagem` text DEFAULT NULL,
  `pedido_id` int(11) DEFAULT NULL,
  `lida` tinyint(1) NOT NULL DEFAULT 0,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `password_resets`
--

CREATE TABLE `password_resets` (
  `id` int(11) NOT NULL,
  `email` varchar(200) NOT NULL,
  `token` varchar(10) NOT NULL,
  `expires_at` datetime NOT NULL,
  `usado` tinyint(1) DEFAULT 0,
  `criado_em` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `pedidos`
--

CREATE TABLE `pedidos` (
  `id` int(11) NOT NULL,
  `cliente_id` int(11) DEFAULT NULL,
  `nome` varchar(200) NOT NULL,
  `email` varchar(200) DEFAULT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `cpf` varchar(20) DEFAULT NULL,
  `bairro_id` int(11) DEFAULT NULL,
  `bairro_nome` varchar(100) DEFAULT NULL,
  `cep` varchar(10) DEFAULT NULL,
  `rua` varchar(200) DEFAULT NULL,
  `numero` varchar(20) DEFAULT NULL,
  `complemento` varchar(100) DEFAULT NULL,
  `cidade` varchar(100) DEFAULT NULL,
  `estado` varchar(2) DEFAULT NULL,
  `subtotal` decimal(10,2) NOT NULL DEFAULT 0.00,
  `desconto` decimal(10,2) NOT NULL DEFAULT 0.00,
  `taxa_entrega` decimal(10,2) NOT NULL DEFAULT 0.00,
  `total` decimal(10,2) NOT NULL,
  `forma_pagamento` enum('pix','dinheiro','cartao') NOT NULL,
  `troco_para` decimal(10,2) DEFAULT NULL,
  `status` enum('Pendente PIX','Confirmado','Em preparo','Entregue','Cancelado','Pago') NOT NULL DEFAULT 'Confirmado',
  `cupom_codigo` varchar(50) DEFAULT NULL,
  `mp_preference_id` varchar(200) DEFAULT NULL,
  `mp_payment_id` varchar(200) DEFAULT NULL,
  `observacao` text DEFAULT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp(),
  `atualizado_em` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `tipo_entrega` enum('entrega','retirada') DEFAULT 'entrega',
  `agendamento_data` date DEFAULT NULL,
  `agendamento_hora` varchar(10) DEFAULT NULL,
  `observacoes` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `pedidos`
--

INSERT INTO `pedidos` (`id`, `cliente_id`, `nome`, `email`, `telefone`, `cpf`, `bairro_id`, `bairro_nome`, `cep`, `rua`, `numero`, `complemento`, `cidade`, `estado`, `subtotal`, `desconto`, `taxa_entrega`, `total`, `forma_pagamento`, `troco_para`, `status`, `cupom_codigo`, `mp_preference_id`, `mp_payment_id`, `observacao`, `criado_em`, `atualizado_em`, `tipo_entrega`, `agendamento_data`, `agendamento_hora`, `observacoes`) VALUES
(36, 9, 'Ana Elenice Ribeiro', 'anaeleniceribeiro@gmail.com', '51999587294', '567.216.170-72', 26, 'Fiuza', '94430-585', 'Rua Cravina', '21', 'Brasil', 'Viamão', 'RS', 30.00, 3.00, 14.00, 41.00, 'pix', NULL, 'Pago', 'SEGUNDOU10', NULL, '147803364389', NULL, '2026-03-02 16:43:27', '2026-03-02 16:44:42', 'entrega', NULL, NULL, NULL),
(37, 10, 'Daiane Rodrigues', 'profdaianerodrigues@gmail.com', '51983047280', '', 28, 'São Tomé', '94460-260', 'Rod. Victorino José Goulart', '76', 'Sala 2', 'Viamão', 'RS', 30.00, 3.00, 4.00, 31.00, 'cartao', NULL, 'Cancelado', 'SEGUNDOU10', NULL, NULL, NULL, '2026-03-02 17:07:29', '2026-03-02 17:46:08', 'entrega', NULL, NULL, NULL),
(38, 10, 'Daiane Rodrigues', 'profdaianerodrigues@gmail.com', '51983047280', '', 28, 'São Tomé', '94460-260', 'Rod. Victorino José Goulart', '76', 'Sala 2', 'Viamão', 'RS', 30.00, 3.00, 4.00, 31.00, 'pix', NULL, 'Pago', 'SEGUNDOU10', NULL, '147810208385', NULL, '2026-03-02 17:33:47', '2026-03-02 17:36:33', 'entrega', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Estrutura para tabela `pedido_itens`
--

CREATE TABLE `pedido_itens` (
  `id` int(11) NOT NULL,
  `pedido_id` int(11) NOT NULL,
  `produto_id` int(11) DEFAULT NULL,
  `nome` varchar(200) NOT NULL,
  `quantidade` int(11) NOT NULL DEFAULT 1,
  `preco_unit` decimal(10,2) NOT NULL DEFAULT 0.00,
  `subtotal` decimal(10,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `pedido_itens`
--

INSERT INTO `pedido_itens` (`id`, `pedido_id`, `produto_id`, `nome`, `quantidade`, `preco_unit`, `subtotal`) VALUES
(27, 36, 2, 'Bolo de Chocolate', 1, 10.00, 10.00),
(28, 36, 1, 'Bolo Misto', 2, 10.00, 20.00),
(29, 37, 2, 'Bolo de Chocolate', 2, 10.00, 20.00),
(30, 37, 1, 'Bolo Misto', 1, 10.00, 10.00),
(31, 38, 2, 'Bolo de Chocolate', 2, 10.00, 20.00),
(32, 38, 1, 'Bolo Misto', 1, 10.00, 10.00);

-- --------------------------------------------------------

--
-- Estrutura para tabela `produtos`
--

CREATE TABLE `produtos` (
  `id` int(11) NOT NULL,
  `nome` varchar(200) NOT NULL,
  `descricao` text DEFAULT NULL,
  `preco` decimal(10,2) NOT NULL DEFAULT 0.00,
  `preco_promo` decimal(10,2) DEFAULT NULL,
  `imagem` varchar(500) DEFAULT NULL,
  `emoji` varchar(10) DEFAULT '',
  `categoria_id` int(11) DEFAULT NULL,
  `disponivel` tinyint(1) NOT NULL DEFAULT 1,
  `destaque` tinyint(1) NOT NULL DEFAULT 0,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `produtos`
--

INSERT INTO `produtos` (`id`, `nome`, `descricao`, `preco`, `preco_promo`, `imagem`, `emoji`, `categoria_id`, `disponivel`, `destaque`, `criado_em`) VALUES
(1, 'Bolo Misto', '', 10.00, NULL, 'uploads/prod_69953700e45261.55803259.jpg', '🍬', 10, 1, 0, '2026-02-18 03:20:07'),
(2, 'Bolo de Chocolate', '', 10.00, NULL, 'uploads/prod_6997b73c7ca2f7.27438542.jpg', '🍬', 10, 1, 0, '2026-02-18 03:29:31'),
(3, 'Bolo de Beijinho', '', 10.00, NULL, 'uploads/prod_6997b72ae46108.70091186.jpg', '🍬', 10, 1, 0, '2026-02-18 03:29:48'),
(4, 'teste', '', 0.01, NULL, NULL, '🍬', NULL, 0, 0, '2026-02-18 03:40:15'),
(5, 'Creme de Ninho com Morango', '', 13.00, NULL, 'uploads/prod_69a5e169314669.61583090.jpg', '🍬', NULL, 1, 0, '2026-02-20 01:25:33'),
(6, 'Bolo trufado de Nutella com ninho', '', 16.00, NULL, 'uploads/prod_69a5e1889acec0.28727490.jpg', '🍬', NULL, 1, 0, '2026-03-02 16:22:14'),
(7, 'Ferrero rocher', '', 14.00, NULL, 'uploads/prod_69a5e11aa0ee92.61014083.jpg', '🍬', NULL, 1, 0, '2026-03-02 16:23:52');

-- --------------------------------------------------------

--
-- Estrutura para tabela `push_subscriptions`
--

CREATE TABLE `push_subscriptions` (
  `id` int(11) NOT NULL,
  `funcionario_id` int(11) NOT NULL,
  `endpoint` text NOT NULL,
  `p256dh` text NOT NULL,
  `auth` varchar(200) NOT NULL,
  `criado_em` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `redes_sociais`
--

CREATE TABLE `redes_sociais` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `url` varchar(500) NOT NULL,
  `icone` varchar(500) DEFAULT '',
  `ordem` int(11) DEFAULT 0,
  `ativo` tinyint(1) DEFAULT 1,
  `criado_em` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `redes_sociais`
--

INSERT INTO `redes_sociais` (`id`, `nome`, `url`, `icone`, `ordem`, `ativo`, `criado_em`) VALUES
(5, 'Instagram', 'https://instagram.com/larrike_doceria', 'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a5/Instagram_icon.png/600px-Instagram_icon.png', 0, 1, '2026-02-18 03:27:24'),
(6, 'WhatsApp', 'https://wa.me/5551984551131', 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6b/WhatsApp.svg/120px-WhatsApp.svg.png', 0, 1, '2026-02-18 03:27:49');

-- --------------------------------------------------------

--
-- Estrutura para tabela `sessoes`
--

CREATE TABLE `sessoes` (
  `id` int(11) NOT NULL,
  `cliente_id` int(11) NOT NULL,
  `token` varchar(64) NOT NULL,
  `expires_at` datetime NOT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `sessoes`
--

INSERT INTO `sessoes` (`id`, `cliente_id`, `token`, `expires_at`, `criado_em`) VALUES
(6, 1, 'd5a1a4c64921cc51f2941e40d306378cf4c974fa0a32458b284158962f684235', '2026-02-25 03:42:17', '2026-02-18 03:42:17'),
(8, 4, '60a430656c3da689000625fc2fb96741f5cb9cc5f4c5dbcf59eb273816eae7e3', '2026-02-27 02:40:23', '2026-02-20 02:40:23'),
(9, 5, '5e7d185121c661d1c9bac8d434751c8ce8cbe5087042d9198393d39b2d3c66da', '2026-02-27 03:17:53', '2026-02-20 03:17:53'),
(11, 1, '31401a0115cfb96204c62b64b91899a53370d14e1a371e0dd2f8b294c9fca546', '2026-03-02 17:57:28', '2026-02-23 17:57:28'),
(12, 7, '80b5ed4ba8a65e04ec4f758d4da60e047adc1dfa3551ef841021def7d5403d3b', '2026-03-03 14:56:02', '2026-02-24 14:56:02'),
(13, 8, '154d5c543ada90dbd4227e083ebb4b29aa47896122b068110b67b88475a11884', '2026-03-08 22:35:49', '2026-03-01 22:35:49'),
(14, 9, '9f00a4f3b4b4eb07339da3d939c9629e252021d59039955901d149ce7b0ee7c4', '2026-03-09 16:38:11', '2026-03-02 16:38:11'),
(15, 10, '41b6a7b7cc5527c20f6762caf85a7530a9f269439970641be2ca260dae62a60d', '2026-03-09 17:03:13', '2026-03-02 17:03:13');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `admin_sessoes`
--
ALTER TABLE `admin_sessoes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `token` (`token`),
  ADD KEY `funcionario_id` (`funcionario_id`);

--
-- Índices de tabela `bairros`
--
ALTER TABLE `bairros`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `chat_mensagens`
--
ALTER TABLE `chat_mensagens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pedido_id` (`pedido_id`);

--
-- Índices de tabela `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `bairro_id` (`bairro_id`);

--
-- Índices de tabela `config`
--
ALTER TABLE `config`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `cupons`
--
ALTER TABLE `cupons`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `codigo` (`codigo`);

--
-- Índices de tabela `formas_pagamento`
--
ALTER TABLE `formas_pagamento`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `funcionarios`
--
ALTER TABLE `funcionarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Índices de tabela `notificacoes`
--
ALTER TABLE `notificacoes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pedido_id` (`pedido_id`);

--
-- Índices de tabela `password_resets`
--
ALTER TABLE `password_resets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `email` (`email`);

--
-- Índices de tabela `pedidos`
--
ALTER TABLE `pedidos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cliente_id` (`cliente_id`),
  ADD KEY `bairro_id` (`bairro_id`);

--
-- Índices de tabela `pedido_itens`
--
ALTER TABLE `pedido_itens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pedido_id` (`pedido_id`),
  ADD KEY `produto_id` (`produto_id`);

--
-- Índices de tabela `produtos`
--
ALTER TABLE `produtos`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `push_subscriptions`
--
ALTER TABLE `push_subscriptions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `funcionario_id` (`funcionario_id`);

--
-- Índices de tabela `redes_sociais`
--
ALTER TABLE `redes_sociais`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `sessoes`
--
ALTER TABLE `sessoes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `token` (`token`),
  ADD KEY `cliente_id` (`cliente_id`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `admin_sessoes`
--
ALTER TABLE `admin_sessoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT de tabela `bairros`
--
ALTER TABLE `bairros`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT de tabela `categorias`
--
ALTER TABLE `categorias`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de tabela `chat_mensagens`
--
ALTER TABLE `chat_mensagens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `clientes`
--
ALTER TABLE `clientes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de tabela `cupons`
--
ALTER TABLE `cupons`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `formas_pagamento`
--
ALTER TABLE `formas_pagamento`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de tabela `funcionarios`
--
ALTER TABLE `funcionarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de tabela `notificacoes`
--
ALTER TABLE `notificacoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT de tabela `password_resets`
--
ALTER TABLE `password_resets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `pedidos`
--
ALTER TABLE `pedidos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT de tabela `pedido_itens`
--
ALTER TABLE `pedido_itens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT de tabela `produtos`
--
ALTER TABLE `produtos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de tabela `push_subscriptions`
--
ALTER TABLE `push_subscriptions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `redes_sociais`
--
ALTER TABLE `redes_sociais`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de tabela `sessoes`
--
ALTER TABLE `sessoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `admin_sessoes`
--
ALTER TABLE `admin_sessoes`
  ADD CONSTRAINT `adm_sess_func` FOREIGN KEY (`funcionario_id`) REFERENCES `funcionarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `chat_mensagens`
--
ALTER TABLE `chat_mensagens`
  ADD CONSTRAINT `chat_pedido` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `clientes`
--
ALTER TABLE `clientes`
  ADD CONSTRAINT `clientes_bairro` FOREIGN KEY (`bairro_id`) REFERENCES `bairros` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `pedidos`
--
ALTER TABLE `pedidos`
  ADD CONSTRAINT `pedidos_bairro` FOREIGN KEY (`bairro_id`) REFERENCES `bairros` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `pedidos_cliente` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `pedido_itens`
--
ALTER TABLE `pedido_itens`
  ADD CONSTRAINT `item_ped` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `item_prod` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `push_subscriptions`
--
ALTER TABLE `push_subscriptions`
  ADD CONSTRAINT `push_func` FOREIGN KEY (`funcionario_id`) REFERENCES `funcionarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `sessoes`
--
ALTER TABLE `sessoes`
  ADD CONSTRAINT `sess_cli` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
