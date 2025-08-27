-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 0.0.0.0
-- Généré le : mer. 27 août 2025 à 21:34
-- Version du serveur : 10.4.28-MariaDB
-- Version de PHP : 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `telmo`
--

-- --------------------------------------------------------

--
-- Structure de la table `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add user', 4, 'add_user'),
(14, 'Can change user', 4, 'change_user'),
(15, 'Can delete user', 4, 'delete_user'),
(16, 'Can view user', 4, 'view_user'),
(17, 'Can add content type', 5, 'add_contenttype'),
(18, 'Can change content type', 5, 'change_contenttype'),
(19, 'Can delete content type', 5, 'delete_contenttype'),
(20, 'Can view content type', 5, 'view_contenttype'),
(21, 'Can add session', 6, 'add_session'),
(22, 'Can change session', 6, 'change_session'),
(23, 'Can delete session', 6, 'delete_session'),
(24, 'Can view session', 6, 'view_session'),
(25, 'Can add sip account', 7, 'add_sipaccount'),
(26, 'Can change sip account', 7, 'change_sipaccount'),
(27, 'Can delete sip account', 7, 'delete_sipaccount'),
(28, 'Can view sip account', 7, 'view_sipaccount');

-- --------------------------------------------------------

--
-- Structure de la table `auth_user`
--

CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `auth_user`
--

INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
(1, 'pbkdf2_sha256$260000$kkIxVPfzIrRGqmf7kIjiKx$tMsTVhONTpP2kN4Q+6IBZFQa2S1iqzqaWA2s+slV4QY=', '2025-08-27 12:58:46.100265', 1, 'admin', '', '', '', 1, 1, '2025-08-26 12:20:04.593634');

-- --------------------------------------------------------

--
-- Structure de la table `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `django_admin_log`
--

INSERT INTO `django_admin_log` (`id`, `action_time`, `object_id`, `object_repr`, `action_flag`, `change_message`, `content_type_id`, `user_id`) VALUES
(1, '2025-08-27 05:58:47.709048', '1', '04001', 1, '[{\"added\": {}}]', 7, 1),
(2, '2025-08-27 05:59:10.765144', '2', '04002', 1, '[{\"added\": {}}]', 7, 1),
(3, '2025-08-27 12:59:06.036791', '3', '04003', 1, '[{\"added\": {}}]', 7, 1),
(4, '2025-08-27 13:48:12.847136', '2', '04002', 2, '[{\"changed\": {\"fields\": [\"Ipaddr\", \"Port\", \"Regseconds\"]}}]', 7, 1),
(5, '2025-08-27 13:53:20.404070', '4', '04004', 1, '[{\"added\": {}}]', 7, 1);

-- --------------------------------------------------------

--
-- Structure de la table `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(6, 'sessions', 'session'),
(7, 'telmo_accounts', 'sipaccount');

-- --------------------------------------------------------

--
-- Structure de la table `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2025-08-26 12:19:17.490941'),
(2, 'auth', '0001_initial', '2025-08-26 12:19:26.526863'),
(3, 'admin', '0001_initial', '2025-08-26 12:19:28.588463'),
(4, 'admin', '0002_logentry_remove_auto_add', '2025-08-26 12:19:28.638880'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2025-08-26 12:19:28.689069'),
(6, 'contenttypes', '0002_remove_content_type_name', '2025-08-26 12:19:29.335583'),
(7, 'auth', '0002_alter_permission_name_max_length', '2025-08-26 12:19:30.434712'),
(8, 'auth', '0003_alter_user_email_max_length', '2025-08-26 12:19:30.561929'),
(9, 'auth', '0004_alter_user_username_opts', '2025-08-26 12:19:30.620310'),
(10, 'auth', '0005_alter_user_last_login_null', '2025-08-26 12:19:31.329326'),
(11, 'auth', '0006_require_contenttypes_0002', '2025-08-26 12:19:31.371140'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2025-08-26 12:19:31.422673'),
(13, 'auth', '0008_alter_user_username_max_length', '2025-08-26 12:19:31.706527'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2025-08-26 12:19:31.848362'),
(15, 'auth', '0010_alter_group_name_max_length', '2025-08-26 12:19:31.990689'),
(16, 'auth', '0011_update_proxy_permissions', '2025-08-26 12:19:32.049553'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2025-08-26 12:19:32.190886'),
(18, 'sessions', '0001_initial', '2025-08-26 12:19:33.173960'),
(19, 'telmo_accounts', '0001_initial', '2025-08-26 12:19:33.498249'),
(20, 'telmo_accounts', '0002_sipaccount_qualify', '2025-08-27 17:57:16.393170');

-- --------------------------------------------------------

--
-- Structure de la table `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('lpv20f1mraotkcgo81za0a361exr7r9p', '.eJxVjMsOwiAQRf-FtSEwMDxcuvcbCMMQqRqalHZl_Hdt0oVu7znnvkTK29rSNuqSJhZnocXpd6NcHrXvgO-532ZZ5r4uE8ldkQcd8jpzfV4O9--g5dG-tVPotdXFumANhQJUrHZETACMxbBHVSNkMIxkmbVxHhCtDlEFylG8P8PUNwE:1urFji:n1r6t41_W5c37vx_6tjO1NZLAPGKJIjmd0MIrWdRKVs', '2025-09-10 12:58:46.316789'),
('twq3koduzzzf6e1avwkcn8g66nn0wo09', '.eJxVjMsOwiAQRf-FtSEwMDxcuvcbCMMQqRqalHZl_Hdt0oVu7znnvkTK29rSNuqSJhZnocXpd6NcHrXvgO-532ZZ5r4uE8ldkQcd8jpzfV4O9--g5dG-tVPotdXFumANhQJUrHZETACMxbBHVSNkMIxkmbVxHhCtDlEFylG8P8PUNwE:1urAeT:L0cAQt9_NQmCotYkiclodCl6-BTf-kp_TvRENsXDGYE', '2025-09-10 07:33:01.899306');

-- --------------------------------------------------------

--
-- Structure de la table `telmo_accounts_sipaccount`
--

CREATE TABLE `telmo_accounts_sipaccount` (
  `id` bigint(20) NOT NULL,
  `name` varchar(50) NOT NULL,
  `secret` varchar(50) NOT NULL,
  `callerid` varchar(50) DEFAULT NULL,
  `context` varchar(50) NOT NULL,
  `host` varchar(15) NOT NULL,
  `credit` decimal(10,2) NOT NULL,
  `type` varchar(10) NOT NULL,
  `disallow` varchar(200) NOT NULL,
  `allow` varchar(200) NOT NULL,
  `callbackextension` varchar(40) NOT NULL,
  `ipaddr` varchar(45) DEFAULT NULL,
  `port` varchar(5) DEFAULT NULL,
  `regseconds` int(11) NOT NULL,
  `nat` varchar(3) NOT NULL,
  `qualify` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `telmo_accounts_sipaccount`
--

INSERT INTO `telmo_accounts_sipaccount` (`id`, `name`, `secret`, `callerid`, `context`, `host`, `credit`, `type`, `disallow`, `allow`, `callbackextension`, `ipaddr`, `port`, `regseconds`, `nat`, `qualify`) VALUES
(1, '04001', '1234', '\"User 04001\" <04001>', 'internal', 'dynamic', 43.00, 'friend', 'all', 'ulaw', '', '192.168.1.113', '47372', 1756323247, 'no', 'yes'),
(2, '04002', '1234', '\"User 04002\" <04002>', 'internal', 'dynamic', 3271.00, 'friend', 'all', 'ulaw', '', '192.168.1.117', '57368', 1756323204, 'no', 'yes'),
(3, '04003', '1234', '\"User 04003\" <04003>', 'internal', 'dynamic', 0.00, 'friend', 'all', 'ulaw', '', NULL, NULL, 0, 'no', 'yes'),
(4, '04004', '1234', '192.168.10.146', 'internal', 'dynamic', 200.00, 'friend', 'all', 'ulaw', '', '192.168.10.106', '38467', 1756306533, 'no', 'yes'),
(5, '04005', '1234', '\"User 04005\" <04005>', 'internal', 'dynamic', 0.00, 'friend', 'all', 'ulaw', '', NULL, NULL, 0, 'no', 'yes'),
(6, '04006', '1234', '\"User 04006\" <04006>', 'internal', 'dynamic', 0.00, 'friend', 'all', 'ulaw', '', NULL, NULL, 0, 'no', 'yes');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Index pour la table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Index pour la table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Index pour la table `auth_user`
--
ALTER TABLE `auth_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Index pour la table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  ADD KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`);

--
-- Index pour la table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  ADD KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`);

--
-- Index pour la table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`);

--
-- Index pour la table `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Index pour la table `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- Index pour la table `telmo_accounts_sipaccount`
--
ALTER TABLE `telmo_accounts_sipaccount`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT pour la table `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT pour la table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT pour la table `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT pour la table `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT pour la table `telmo_accounts_sipaccount`
--
ALTER TABLE `telmo_accounts_sipaccount`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Contraintes pour la table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Contraintes pour la table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Contraintes pour la table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Contraintes pour la table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
