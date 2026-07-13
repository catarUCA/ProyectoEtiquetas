SET FOREIGN_KEY_CHECKS=0;

CREATE TABLE `collection_images` (
  `collection_id` bigint(20) unsigned NOT NULL,
  `image_id` bigint(20) unsigned NOT NULL COMMENT 'img_id en Qdrant',
  `sort_order` int(10) unsigned NOT NULL DEFAULT 0,
  `added_by` bigint(20) unsigned NOT NULL,
  `added_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`collection_id`,`image_id`),
  KEY `idx_ci_added_by` (`added_by`),
  CONSTRAINT `fk_ci_collection` FOREIGN KEY (`collection_id`) REFERENCES `collections` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_ci_user` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `collection_labels` (
  `collection_id` bigint(20) unsigned NOT NULL,
  `label_id` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`collection_id`,`label_id`),
  KEY `fk_cl_label` (`label_id`),
  CONSTRAINT `fk_cl_collection` FOREIGN KEY (`collection_id`) REFERENCES `collections` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_cl_label` FOREIGN KEY (`label_id`) REFERENCES `labels` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `collection_labels` (`collection_id`, `label_id`) VALUES
(3, 17);

CREATE TABLE `collections` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `small_description` text DEFAULT NULL,
  `description` text DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `is_public` tinyint(1) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 0,
  `created_by` bigint(20) unsigned NOT NULL,
  `updated_by` bigint(20) unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_collections_slug` (`slug`),
  KEY `idx_col_created_by` (`created_by`),
  KEY `fk_col_updated_by` (`updated_by`),
  CONSTRAINT `fk_col_creator` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_col_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `collections` (`id`, `name`, `slug`, `small_description`, `description`, `start_date`, `end_date`, `is_public`, `is_active`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES
(3, 'Colección de Etiquetas Históricas: Destilerías Lopez y Reig', 'colección-de-etiquetas-históricas-destilerías-lopez-y-reig', 'Esta colección digital preserva el patrimonio gráfico de las Destilerías Lopez y Reig, referentes de la tradición licorera de Sanlúcar de Barrameda. A través de una cuidada selección de etiquetas cromolitográficas del siglo XIX, la muestra recorre la evolución visual de la firma, destacando el uso de escenas costumbristas, iconografía heráldica y elegantes orlas florales. Desde sus célebres aguardientes hasta sus jarabes artesanales, cada pieza es un testimonio del arte publicitario antiguo y de', '<p>Bienvenidos a este catálogo visual dedicado al legado gráfico de <strong>Lopez y Reig</strong>, una de las firmas más emblemáticas de la tradición licorera de <strong>Sanlúcar de Barrameda</strong>. Esta colección reúne una cuidada selección de etiquetas de finales del siglo XIX y principios del XX, un periodo dorado donde la <strong>cromolitografía</strong> transformó el envase comercial en una pieza de arte costumbrista.</p><p>A través de estas piezas, se puede apreciar la maestría de los talleres litográficos de la época (como el de P. Muñoz en Málaga), que utilizaban escenas de <strong>galanteo, festividades andaluzas y ambientes de bodega</strong> para dotar a sus productos de un aura de distinción y elegancia. La repetición de elementos iconográficos como el <strong>escudo heráldico coronado</strong> y las orlas florales no solo garantizaba la autenticidad frente a imitaciones, sino que consolidó una identidad de marca inconfundible.</p><p>Nuestra colección explora desde los populares aguardientes como la <strong>Cazalla</strong>, hasta jarabes medicinales y licores de postre como la <strong>Vainilla</strong>, documentando cómo una misma matriz artística servía de vehículo para toda una gama de productos artesanales que llevaron el nombre de Sanlúcar por todo el país.</p>', '2026-06-07', '2026-06-28', 1, 1, 1, 1, '2026-06-08 15:46:53', '2026-06-08 15:46:53');

CREATE TABLE `collections_notes` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `image_id` bigint(20) unsigned NOT NULL,
  `author_id` bigint(20) unsigned NOT NULL,
  `body` text NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_notes_image` (`image_id`),
  KEY `idx_notes_author` (`author_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `collections_notes` (`id`, `image_id`, `author_id`, `body`, `created_at`, `updated_at`) VALUES
(1, 1, 1, '<p>angel con caliz</p>', '2026-06-05 08:36:35', '2026-06-05 08:36:37'),
(2, 12, 1, '<p>Esta etiqueta representa una fiesta en el campo</p>', '2026-06-05 11:35:34', '2026-06-05 11:35:44'),
(3, 14, 1, '<p>Etiqueta del siglo xx.i, que recoroeirerieurioeu</p>', '2026-06-08 12:16:50', '2026-06-08 12:16:50'),
(4, 30, 1, '<p>Esta etiqueta de <strong>Cazalla</strong> destaca por su refinada <strong>cromolitografía</strong> de estilo costumbrista, característica de la firma <strong>Lopez y Reig</strong> (Sucesores de José A. Reig). La composición central presenta una escena de galanteo protagonizada por un <strong>personaje con atuendo torero</strong> y damas con abanicos, evocando la elegancia de las fiestas andaluzas de época. Enmarcada por una orla decorativa con motivos florales, la etiqueta incluye el <strong>escudo de armas coronado</strong> en el ángulo superior izquierdo, un elemento común en el etiquetado premium de la época para denotar prestigio y calidad artesanal.</p>', '2026-06-08 15:37:55', '2026-06-08 15:37:55'),
(5, 38, 1, '<p>Esta etiqueta litográfica, destinada al licor de <strong>Vainilla</strong>, presenta una escena costumbrista que traslada el foco del paseo al interior de una <strong>taberna o bodega</strong>. La ilustración muestra a un grupo de figuras —incluyendo hombres con chaquetillas cortas y mujeres con mantillas— compartiendo una mesa redonda en actitud social, reforzando la asociación del producto con el <strong>ocio festivo</strong>. Conserva los elementos de identidad de la casa Reig: el <strong>escudo heráldico coronado</strong> en el ángulo superior izquierdo, la mención a <strong>Sanlúcar de Barrameda</strong> en el lateral y una paleta cromática vibrante que destaca sobre el fondo de barriles y estanterías de botellas, subrayando la tradición licorera de la firma.</p>', '2026-06-08 15:38:33', '2026-06-08 15:38:33'),
(6, 39, 1, '<blockquote>Esta etiqueta de <strong>Jarabe de Zarzaparrilla</strong> es un claro ejemplo del uso de <strong>matrices gráficas compartidas</strong> por la firma <strong>Lopez y Reig</strong>, ya que emplea la <strong>misma ilustración costumbrista de bodega</strong> utilizada para el licor de Vainilla. La escena muestra a un grupo social brindando en un entorno de toneles y anaqueles, pero se distingue por la inclusión de la leyenda <strong>"SUCESOR: JOSÉ A. REIG."</strong> en la parte superior. Esta reutilización de la imagen central para distintos productos subraya una práctica común en la litografía de la época, donde la identidad de la marca Reig y el prestigio de <strong>Sanlúcar de Barrameda</strong> primaban sobre la diferenciación visual de cada bebida.</blockquote><p><br></p>', '2026-06-08 15:39:44', '2026-06-08 15:39:44'),
(7, 31, 1, '<p>Esta etiqueta de <strong>Carabanchel 1.ª</strong> rompe con las escenas anteriores al presentar una composición de <strong>galanteo al aire libre</strong>. La ilustración muestra a un caballero con casaca y peluca ofreciendo un ramo de flores a dos damas ataviadas con mantillas blancas y abanicos, en lo que parece ser un jardín o paseo. A diferencia de las piezas de bodega, esta incluye en el ángulo inferior derecho la firma de la imprenta: <strong>"Imp. y Lit. de P. Muñoz, Málaga"</strong>, lo que aporta un valor documental extra sobre el origen de la gráfica. Mantiene la coherencia de la serie de <strong>Lopez y Reig</strong> mediante el uso del escudo heráldico coronado y la característica franja lateral de <strong>Sanlúcar de Barrameda</strong>, consolidando la imagen romántica y aristocrática de la marca.</p>', '2026-06-08 15:40:09', '2026-06-08 15:40:09');

CREATE TABLE `image_labels` (
  `image_id` bigint(20) unsigned NOT NULL COMMENT 'img_id en Qdrant',
  `label_id` bigint(20) unsigned NOT NULL,
  `assigned_by` bigint(20) unsigned NOT NULL,
  `assigned_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`image_id`,`label_id`),
  KEY `idx_il_label` (`label_id`),
  KEY `idx_il_assigned_by` (`assigned_by`),
  CONSTRAINT `fk_il_label` FOREIGN KEY (`label_id`) REFERENCES `labels` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_il_user` FOREIGN KEY (`assigned_by`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `image_labels` (`image_id`, `label_id`, `assigned_by`, `assigned_at`) VALUES
(1, 15, 1, '2026-06-04 17:52:07'),
(3, 15, 1, '2026-06-04 17:52:16'),
(7, 14, 1, '2026-06-04 16:50:13'),
(12, 16, 1, '2026-06-05 11:32:38'),
(14, 17, 1, '2026-06-08 12:15:50'),
(16, 19, 1, '2026-06-10 07:24:18'),
(16, 20, 1, '2026-06-10 07:24:18'),
(30, 17, 1, '2026-06-09 09:34:10'),
(30, 18, 1, '2026-06-09 09:34:10'),
(31, 17, 1, '2026-06-08 15:40:01'),
(38, 17, 1, '2026-06-08 15:38:07'),
(39, 17, 1, '2026-06-10 07:24:28'),
(39, 20, 1, '2026-06-10 07:24:28'),
(46, 21, 1, '2026-06-16 08:48:47'),
(55, 18, 1, '2026-06-09 09:34:00');

CREATE TABLE `image_notes` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `image_id` bigint(20) unsigned NOT NULL,
  `author_id` bigint(20) unsigned NOT NULL,
  `body` text NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_notes_image` (`image_id`),
  KEY `idx_notes_author` (`author_id`),
  CONSTRAINT `fk_notes_author` FOREIGN KEY (`author_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `image_notes` (`id`, `image_id`, `author_id`, `body`, `created_at`, `updated_at`) VALUES
(8, 1, 1, '<p>revisa la bodega</p>', '2026-06-05 08:36:47', '2026-06-05 08:36:47'),
(9, 12, 1, '<p>Esta etiqueta me la dio Paco Odero</p>', '2026-06-05 11:32:57', '2026-06-05 11:32:57'),
(10, 14, 1, '<p>la adquirí en Marid</p>', '2026-06-08 12:16:08', '2026-06-08 12:16:08'),
(11, 55, 1, '<p>Esta etique muestra el edificio de domecq</p>', '2026-06-09 09:34:50', '2026-06-09 09:34:56');

CREATE TABLE `labels` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `color` char(7) DEFAULT '#6366f1' COMMENT 'hex color for UI',
  `created_by` bigint(20) unsigned NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_labels_slug` (`slug`),
  KEY `idx_labels_created_by` (`created_by`),
  CONSTRAINT `fk_labels_creator` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `labels` (`id`, `name`, `slug`, `description`, `color`, `created_by`, `is_active`, `created_at`, `updated_at`) VALUES
(14, 'Pto. Santa Maria', 'pto-santa-maria', NULL, '#ef4444', 1, 1, '2026-06-04 16:50:13', '2026-06-04 16:50:13'),
(15, 'Consagrar', 'consagrar', NULL, '#64748b', 1, 1, '2026-06-04 17:52:07', '2026-06-04 17:52:07'),
(16, 'jarabes', 'jarabes', NULL, '#22c55e', 1, 1, '2026-06-05 11:32:38', '2026-06-05 11:32:38'),
(17, 'lopezyreig', 'lopezyreig', NULL, '#06b6d4', 1, 1, '2026-06-08 12:15:50', '2026-06-08 12:15:50'),
(18, 'sombrillas', 'sombrillas', NULL, '#14b8a6', 1, 1, '2026-06-09 09:34:00', '2026-06-09 09:34:00'),
(19, 'PuertoSantaMaria', 'puertosantamaria', NULL, '#64748b', 1, 1, '2026-06-10 07:24:10', '2026-06-10 07:24:10'),
(20, 'Café', 'café', NULL, '#ef4444', 1, 1, '2026-06-10 07:24:18', '2026-06-10 07:24:18'),
(21, 'mexico', 'mexico', NULL, '#3b82f6', 1, 1, '2026-06-16 08:48:47', '2026-06-16 08:48:47');

CREATE TABLE `parameters` (
  `session` int(11) NOT NULL DEFAULT 10,
  `session_close` int(11) NOT NULL DEFAULT 1,
  `time_label` int(11) NOT NULL DEFAULT 20,
  `time_index` int(11) NOT NULL DEFAULT 30
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `parameters` (`session`, `session_close`, `time_label`, `time_index`) VALUES
(15, 2, 10, 30);

CREATE TABLE `roles` (
  `id` smallint(5) unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(50) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_roles_code` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `roles` (`id`, `code`, `name`, `description`) VALUES
(1, 'ADMIN', 'Admin', NULL),
(2, 'RESEARCHER', 'Researcher', NULL),
(3, 'UPLOADER', 'Uploader', NULL),
(4, 'USER', 'User', NULL),
(5, 'PUBLISHER', 'Publisher', NULL);

CREATE TABLE `user_activity_logs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `user_email` varchar(255) DEFAULT NULL,
  `action` varchar(80) NOT NULL,
  `method` varchar(10) NOT NULL,
  `path` varchar(255) NOT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(512) DEFAULT NULL,
  `details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`details`)),
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_user_activity_user_created` (`user_id`,`created_at`),
  KEY `idx_user_activity_action_created` (`action`,`created_at`),
  KEY `idx_user_activity_created` (`created_at`),
  CONSTRAINT `fk_user_activity_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=143 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `user_activity_logs` (`id`, `user_id`, `user_email`, `action`, `method`, `path`, `ip_address`, `user_agent`, `details`, `created_at`) VALUES
(1, 1, 'admin@example.com', 'session_validate', 'GET', '/auth/me', '10.143.102.127', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-24 11:02:21'),
(2, 1, 'admin@example.com', 'session_validate', 'GET', '/auth/me', '10.143.102.127', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-24 11:02:21'),
(3, 1, 'admin@example.com', 'api_request', 'GET', '/etiquetas-token', '10.143.102.127', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-24 11:02:21'),
(4, 1, 'admin@example.com', 'api_request', 'GET', '/labels', '10.143.102.127', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":{"q":""}}', '2026-06-24 11:02:21'),
(5, 1, 'admin@example.com', 'api_request', 'GET', '/images', '10.143.102.127', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":{"page":"0","limit":"20"}}', '2026-06-24 11:02:21'),
(6, 1, 'admin@example.com', 'data_change', 'POST', '/search', '10.143.102.127', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-24 11:02:25'),
(7, 1, 'admin@example.com', 'admin_request', 'GET', '/admin/images/162', '10.143.102.127', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-24 11:02:31'),
(8, 1, 'admin@example.com', 'admin_request', 'GET', '/admin/images/198', '10.143.102.127', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-24 11:02:46'),
(9, 1, 'admin@example.com', 'session_validate', 'GET', '/auth/me', '10.143.102.127', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-24 11:06:31'),
(10, 1, 'admin@example.com', 'session_validate', 'GET', '/auth/me', '10.143.102.127', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-24 11:06:31'),
(11, 1, 'admin@example.com', 'api_request', 'GET', '/labels', '10.143.102.127', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":{"q":""}}', '2026-06-24 11:06:31'),
(12, 1, 'admin@example.com', 'api_request', 'GET', '/etiquetas-token', '10.143.102.127', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-24 11:06:31'),
(13, 1, 'admin@example.com', 'api_request', 'GET', '/images', '10.143.102.127', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":{"page":"0","limit":"20"}}', '2026-06-24 11:06:31'),
(14, 1, 'admin@example.com', 'api_request', 'GET', '/image-meta/14', '10.143.102.127', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-24 11:06:34'),
(15, 1, 'admin@example.com', 'api_request', 'GET', '/labels', '10.143.102.127', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":{"q":""}}', '2026-06-24 11:06:34'),
(16, 1, 'admin@example.com', 'api_request', 'GET', '/images/14', '10.143.102.127', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-24 11:06:35'),
(17, 1, 'admin@example.com', 'api_request', 'GET', '/labels', '10.143.102.127', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":{"q":""}}', '2026-06-24 11:06:54'),
(18, 1, 'admin@example.com', 'api_request', 'GET', '/images', '10.143.102.127', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":{"page":"0","limit":"20"}}', '2026-06-24 11:06:54'),
(19, 1, 'admin@example.com', 'api_request', 'GET', '/image-meta/15', '10.143.102.127', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-24 11:06:56'),
(20, 1, 'admin@example.com', 'api_request', 'GET', '/labels', '10.143.102.127', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":{"q":""}}', '2026-06-24 11:06:56'),
(21, 1, 'admin@example.com', 'api_request', 'GET', '/image-meta/44', '10.143.102.127', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-24 11:07:00'),
(22, 1, 'admin@example.com', 'api_request', 'GET', '/labels', '10.143.102.127', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":{"q":""}}', '2026-06-24 11:07:00'),
(23, 1, 'admin@example.com', 'data_change', 'POST', '/search', '10.143.102.127', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-24 11:07:07'),
(24, 1, 'admin@example.com', 'login_success', 'POST', '/auth/login', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '{"roles":["ADMIN","RESEARCHER","UPLOADER"],"client":{"source":"login_screen","timezone":"Europe/Madrid","language":"es-ES","platform":"Win32","screen":"2560x1440"}}', '2026-06-24 15:03:10'),
(25, 1, 'admin@example.com', 'session_validate', 'GET', '/auth/me', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '{"query":null}', '2026-06-24 15:03:10'),
(26, 1, 'admin@example.com', 'session_validate', 'GET', '/auth/me', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '{"query":null}', '2026-06-24 15:03:10'),
(27, 1, 'admin@example.com', 'api_request', 'GET', '/images', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '{"query":{"page":"0","limit":"20"}}', '2026-06-24 15:03:10'),
(28, 1, 'admin@example.com', 'api_request', 'GET', '/etiquetas-token', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '{"query":null}', '2026-06-24 15:03:10'),
(29, 1, 'admin@example.com', 'api_request', 'GET', '/labels', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '{"query":{"q":""}}', '2026-06-24 15:03:10'),
(30, 1, 'admin@example.com', 'api_request', 'GET', '/image-meta/17', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '{"query":null}', '2026-06-24 15:04:10'),
(31, 1, 'admin@example.com', 'api_request', 'GET', '/labels', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '{"query":{"q":""}}', '2026-06-24 15:04:10'),
(32, 1, 'admin@example.com', 'login_success', 'POST', '/auth/login', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '{"roles":["ADMIN","RESEARCHER","UPLOADER"],"client":{"source":"login_screen","timezone":"Europe/Madrid","language":"es-ES","platform":"Win32","screen":"2560x1440"}}', '2026-06-24 15:19:14'),
(33, 1, 'admin@example.com', 'session_validate', 'GET', '/auth/me', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '{"query":null}', '2026-06-24 15:19:14'),
(34, 1, 'admin@example.com', 'session_validate', 'GET', '/auth/me', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '{"query":null}', '2026-06-24 15:19:14'),
(35, 1, 'admin@example.com', 'api_request', 'GET', '/etiquetas-token', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '{"query":null}', '2026-06-24 15:19:14'),
(36, 1, 'admin@example.com', 'api_request', 'GET', '/images', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '{"query":{"page":"0","limit":"20"}}', '2026-06-24 15:19:15'),
(37, 1, 'admin@example.com', 'api_request', 'GET', '/labels', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '{"query":{"q":""}}', '2026-06-24 15:19:15'),
(38, 1, 'admin@example.com', 'api_request', 'GET', '/etiquetas-token', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '{"query":null}', '2026-06-24 15:19:27'),
(39, 1, 'admin@example.com', 'api_request', 'GET', '/etiquetas-token', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '{"query":null}', '2026-06-24 15:19:34'),
(40, 1, 'admin@example.com', 'api_request', 'GET', '/etiquetas-token', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '{"query":null}', '2026-06-24 15:19:38'),
(41, 1, 'admin@example.com', 'session_validate', 'GET', '/auth/me', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '{"query":null}', '2026-06-24 15:21:20'),
(42, 1, 'admin@example.com', 'session_validate', 'GET', '/auth/me', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '{"query":null}', '2026-06-24 15:21:20'),
(43, 1, 'admin@example.com', 'api_request', 'GET', '/etiquetas-token', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '{"query":null}', '2026-06-24 15:21:20'),
(44, 1, 'admin@example.com', 'api_request', 'GET', '/labels', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '{"query":{"q":""}}', '2026-06-24 15:21:20'),
(45, 1, 'admin@example.com', 'api_request', 'GET', '/images', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '{"query":{"page":"0","limit":"20"}}', '2026-06-24 15:21:20'),
(46, 1, 'admin@example.com', 'data_change', 'POST', '/search', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '{"query":null}', '2026-06-24 15:21:37'),
(47, 1, 'admin@example.com', 'api_request', 'GET', '/images/165', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '{"query":null}', '2026-06-24 15:21:40'),
(48, 1, 'admin@example.com', 'login_success', 'POST', '/auth/login', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '{"roles":["ADMIN","RESEARCHER","UPLOADER"],"client":{"source":"login_screen","timezone":"Europe/Madrid","language":"es-ES","platform":"Win32","screen":"2560x1440"}}', '2026-06-26 17:44:28'),
(49, 1, 'admin@example.com', 'session_validate', 'GET', '/auth/me', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '{"query":null}', '2026-06-26 17:44:28'),
(50, 1, 'admin@example.com', 'session_validate', 'GET', '/auth/me', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '{"query":null}', '2026-06-26 17:44:29'),
(51, 1, 'admin@example.com', 'api_request', 'GET', '/etiquetas-token', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '{"query":null}', '2026-06-26 17:44:29'),
(52, 1, 'admin@example.com', 'api_request', 'GET', '/images', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '{"query":{"page":"0","limit":"20"}}', '2026-06-26 17:44:29'),
(53, 1, 'admin@example.com', 'api_request', 'GET', '/labels', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '{"query":{"q":""}}', '2026-06-26 17:44:29'),
(54, 1, 'admin@example.com', 'api_request', 'GET', '/image-meta/14', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '{"query":null}', '2026-06-26 17:44:36'),
(55, 1, 'admin@example.com', 'api_request', 'GET', '/labels', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '{"query":{"q":""}}', '2026-06-26 17:44:36'),
(56, 1, 'admin@example.com', 'api_request', 'GET', '/image-meta/16', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '{"query":null}', '2026-06-26 17:44:41'),
(57, 1, 'admin@example.com', 'api_request', 'GET', '/labels', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '{"query":{"q":""}}', '2026-06-26 17:44:41'),
(58, 1, 'admin@example.com', 'admin_request', 'GET', '/admin/researcher-requests', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '{"query":null}', '2026-06-26 17:44:52'),
(59, 1, 'admin@example.com', 'admin_request', 'GET', '/admin/description-settings', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '{"query":null}', '2026-06-26 17:44:54'),
(60, 1, 'admin@example.com', 'admin_request', 'GET', '/admin/parameters', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '{"query":null}', '2026-06-26 17:45:00'),
(61, 1, 'admin@example.com', 'api_request', 'GET', '/labels', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '{"query":{"q":""}}', '2026-06-26 17:45:06'),
(62, 1, 'admin@example.com', 'api_request', 'GET', '/images', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '{"query":{"page":"0","limit":"20"}}', '2026-06-26 17:45:06'),
(63, 1, 'admin@example.com', 'api_request', 'GET', '/image-meta/14', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '{"query":null}', '2026-06-26 17:45:08'),
(64, 1, 'admin@example.com', 'api_request', 'GET', '/labels', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '{"query":{"q":""}}', '2026-06-26 17:45:08'),
(65, 1, 'admin@example.com', 'login_success', 'POST', '/auth/login', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"roles":["ADMIN","RESEARCHER","UPLOADER"],"client":{"source":"login_screen","timezone":"Europe/Madrid","language":"es-ES","platform":"Win32","screen":"2560x1440"}}', '2026-06-27 16:06:39'),
(66, 1, 'admin@example.com', 'session_validate', 'GET', '/auth/me', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-27 16:06:39'),
(67, 1, 'admin@example.com', 'session_validate', 'GET', '/auth/me', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-27 16:06:40'),
(68, 1, 'admin@example.com', 'api_request', 'GET', '/etiquetas-token', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-27 16:06:40'),
(69, 1, 'admin@example.com', 'api_request', 'GET', '/images', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":{"page":"0","limit":"20"}}', '2026-06-27 16:06:40'),
(70, 1, 'admin@example.com', 'api_request', 'GET', '/labels', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":{"q":""}}', '2026-06-27 16:06:40'),
(71, 1, 'admin@example.com', 'admin_request', 'GET', '/admin/users', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-27 16:06:43'),
(72, 1, 'admin@example.com', 'login_success', 'POST', '/auth/login', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"roles":["ADMIN","RESEARCHER","UPLOADER"],"client":{"source":"login_screen","timezone":"Europe/Madrid","language":"es-ES","platform":"Win32","screen":"2560x1440"}}', '2026-06-28 12:21:18'),
(73, 1, 'admin@example.com', 'session_validate', 'GET', '/auth/me', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-28 12:21:18'),
(74, 1, 'admin@example.com', 'session_validate', 'GET', '/auth/me', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-28 12:21:18'),
(75, 1, 'admin@example.com', 'api_request', 'GET', '/etiquetas-token', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-28 12:21:18'),
(76, 1, 'admin@example.com', 'api_request', 'GET', '/labels', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":{"q":""}}', '2026-06-28 12:21:18'),
(77, 1, 'admin@example.com', 'api_request', 'GET', '/images', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":{"page":"0","limit":"20"}}', '2026-06-28 12:21:18'),
(78, 1, 'admin@example.com', 'api_request', 'GET', '/etiquetas-token', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-28 12:21:42'),
(79, 1, 'admin@example.com', 'api_request', 'GET', '/etiquetas-token', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-28 12:21:49'),
(80, 1, 'admin@example.com', 'api_request', 'GET', '/etiquetas-token', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-28 12:21:54'),
(81, 1, 'admin@example.com', 'api_request', 'GET', '/etiquetas-token', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-28 12:21:57'),
(82, 1, 'admin@example.com', 'login_success', 'POST', '/auth/login', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"roles":["ADMIN","RESEARCHER","UPLOADER"],"client":{"source":"login_screen","timezone":"Europe/Madrid","language":"es-ES","platform":"Win32","screen":"2560x1440"}}', '2026-06-28 15:25:09'),
(83, 1, 'admin@example.com', 'session_validate', 'GET', '/auth/me', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-28 15:25:09'),
(84, 1, 'admin@example.com', 'session_validate', 'GET', '/auth/me', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-28 15:25:09'),
(85, 1, 'admin@example.com', 'api_request', 'GET', '/labels', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":{"q":""}}', '2026-06-28 15:25:09'),
(86, 1, 'admin@example.com', 'api_request', 'GET', '/images', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":{"page":"0","limit":"20"}}', '2026-06-28 15:25:09'),
(87, 1, 'admin@example.com', 'api_request', 'GET', '/etiquetas-token', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-28 15:25:09'),
(88, 1, 'admin@example.com', 'login_success', 'POST', '/auth/login', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"roles":["ADMIN","RESEARCHER","UPLOADER"],"client":{"source":"login_screen","timezone":"Europe/Madrid","language":"es-ES","platform":"Win32","screen":"2560x1440"}}', '2026-06-28 15:58:47'),
(89, 1, 'admin@example.com', 'session_validate', 'GET', '/auth/me', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-28 15:58:47'),
(90, 1, 'admin@example.com', 'session_validate', 'GET', '/auth/me', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-28 15:58:47'),
(91, 1, 'admin@example.com', 'api_request', 'GET', '/etiquetas-token', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-28 15:58:47'),
(92, 1, 'admin@example.com', 'api_request', 'GET', '/labels', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":{"q":""}}', '2026-06-28 15:58:47'),
(93, 1, 'admin@example.com', 'api_request', 'GET', '/images', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":{"page":"0","limit":"20"}}', '2026-06-28 15:58:47'),
(94, 1, 'admin@example.com', 'api_request', 'GET', '/image-meta/12', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-28 15:59:40'),
(95, 1, 'admin@example.com', 'api_request', 'GET', '/labels', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":{"q":""}}', '2026-06-28 15:59:40'),
(96, 1, 'admin@example.com', 'api_request', 'GET', '/image-meta/14', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-28 15:59:48'),
(97, 1, 'admin@example.com', 'api_request', 'GET', '/labels', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":{"q":""}}', '2026-06-28 15:59:48'),
(98, 1, 'admin@example.com', 'api_request', 'GET', '/image-meta/15', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-28 15:59:50'),
(99, 1, 'admin@example.com', 'api_request', 'GET', '/labels', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":{"q":""}}', '2026-06-28 15:59:50'),
(100, 1, 'admin@example.com', 'api_request', 'GET', '/image-meta/16', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-28 15:59:57'),
(101, 1, 'admin@example.com', 'api_request', 'GET', '/labels', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":{"q":""}}', '2026-06-28 15:59:57'),
(102, 1, 'admin@example.com', 'api_request', 'GET', '/etiquetas-token', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-28 16:01:15'),
(103, 1, 'admin@example.com', 'api_request', 'GET', '/etiquetas-token', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-28 16:01:20'),
(104, 1, 'admin@example.com', 'admin_request', 'GET', '/admin/users', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-28 16:01:30'),
(105, 1, 'admin@example.com', 'login_success', 'POST', '/auth/login', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"roles":["ADMIN","RESEARCHER","UPLOADER"],"client":{"source":"login_screen","timezone":"Europe/Madrid","language":"es-ES","platform":"Win32","screen":"2560x1440"}}', '2026-06-28 16:17:00'),
(106, 1, 'admin@example.com', 'session_validate', 'GET', '/auth/me', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-28 16:17:00'),
(107, 1, 'admin@example.com', 'session_validate', 'GET', '/auth/me', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-28 16:17:00'),
(108, 1, 'admin@example.com', 'api_request', 'GET', '/etiquetas-token', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-28 16:17:00'),
(109, 1, 'admin@example.com', 'api_request', 'GET', '/labels', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":{"q":""}}', '2026-06-28 16:17:00'),
(110, 1, 'admin@example.com', 'api_request', 'GET', '/images', '185.114.64.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":{"page":"0","limit":"20"}}', '2026-06-28 16:17:00'),
(111, 1, 'admin@example.com', 'login_success', 'POST', '/auth/login', '150.214.77.149', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"roles":["ADMIN","RESEARCHER","UPLOADER"],"client":{"source":"login_screen","timezone":"Europe/Madrid","language":"en-US","platform":"Win32","screen":"2048x1280"}}', '2026-06-29 08:15:56'),
(112, 1, 'admin@example.com', 'session_validate', 'GET', '/auth/me', '150.214.77.149', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-29 08:15:56'),
(113, 1, 'admin@example.com', 'session_validate', 'GET', '/auth/me', '150.214.77.149', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-29 08:15:56'),
(114, 1, 'admin@example.com', 'api_request', 'GET', '/labels', '150.214.77.149', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":{"q":""}}', '2026-06-29 08:15:56'),
(115, 1, 'admin@example.com', 'api_request', 'GET', '/etiquetas-token', '150.214.77.149', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-29 08:15:56'),
(116, 1, 'admin@example.com', 'api_request', 'GET', '/images', '150.214.77.149', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":{"page":"0","limit":"20"}}', '2026-06-29 08:15:56'),
(117, 1, 'admin@example.com', 'api_request', 'GET', '/image-meta/42', '150.214.77.149', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-29 08:16:11'),
(118, 1, 'admin@example.com', 'api_request', 'GET', '/labels', '150.214.77.149', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":{"q":""}}', '2026-06-29 08:16:11'),
(119, 1, 'admin@example.com', 'session_validate', 'GET', '/auth/me', '150.214.77.149', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-29 08:29:17'),
(120, 1, 'admin@example.com', 'session_validate', 'GET', '/auth/me', '150.214.77.149', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-29 08:29:17'),
(121, 1, 'admin@example.com', 'api_request', 'GET', '/etiquetas-token', '150.214.77.149', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-29 08:29:17'),
(122, 1, 'admin@example.com', 'api_request', 'GET', '/labels', '150.214.77.149', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":{"q":""}}', '2026-06-29 08:29:17'),
(123, 1, 'admin@example.com', 'api_request', 'GET', '/images', '150.214.77.149', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":{"page":"0","limit":"20"}}', '2026-06-29 08:29:17'),
(124, 1, 'admin@example.com', 'session_refresh', 'POST', '/auth/refresh', '150.214.77.149', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-29 08:29:20'),
(125, 1, 'admin@example.com', 'api_request', 'GET', '/etiquetas-token', '150.214.77.149', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-29 08:29:20'),
(126, 1, 'admin@example.com', 'admin_request', 'GET', '/admin/users', '150.214.77.149', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-29 08:29:23'),
(127, 1, 'admin@example.com', 'data_change', 'POST', '/search', '150.214.77.149', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-29 08:29:32'),
(128, 1, 'admin@example.com', 'api_request', 'GET', '/images/237', '150.214.77.149', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-29 08:29:37'),
(129, 1, 'admin@example.com', 'api_request', 'GET', '/labels', '150.214.77.149', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":{"q":""}}', '2026-06-29 08:30:27'),
(130, 1, 'admin@example.com', 'api_request', 'GET', '/images', '150.214.77.149', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":{"page":"0","limit":"20"}}', '2026-06-29 08:30:27'),
(131, 1, 'admin@example.com', 'api_request', 'GET', '/images', '150.214.77.149', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":{"page":"1","limit":"20"}}', '2026-06-29 08:30:30'),
(132, 1, 'admin@example.com', 'api_request', 'GET', '/images', '150.214.77.149', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":{"page":"2","limit":"20"}}', '2026-06-29 08:30:38'),
(133, 1, 'admin@example.com', 'api_request', 'GET', '/images', '150.214.77.149', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":{"page":"3","limit":"20"}}', '2026-06-29 08:30:40'),
(134, 1, 'admin@example.com', 'api_request', 'GET', '/images', '150.214.77.149', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":{"page":"4","limit":"20"}}', '2026-06-29 08:30:42'),
(135, 1, 'admin@example.com', 'api_request', 'GET', '/images', '150.214.77.149', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":{"page":"5","limit":"20"}}', '2026-06-29 08:30:44'),
(136, 1, 'admin@example.com', 'api_request', 'GET', '/images', '150.214.77.149', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":{"page":"6","limit":"20"}}', '2026-06-29 08:30:47'),
(137, 1, 'admin@example.com', 'api_request', 'GET', '/image-meta/150', '150.214.77.149', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":null}', '2026-06-29 08:30:54'),
(138, 1, 'admin@example.com', 'api_request', 'GET', '/labels', '150.214.77.149', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":{"q":""}}', '2026-06-29 08:30:54'),
(139, 1, 'admin@example.com', 'api_request', 'GET', '/images', '150.214.77.149', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":{"page":"7","limit":"20"}}', '2026-06-29 08:31:01'),
(140, 1, 'admin@example.com', 'api_request', 'GET', '/images', '150.214.77.149', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":{"page":"8","limit":"20"}}', '2026-06-29 08:31:04'),
(141, 1, 'admin@example.com', 'api_request', 'GET', '/images', '150.214.77.149', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":{"page":"9","limit":"20"}}', '2026-06-29 08:31:07'),
(142, 1, 'admin@example.com', 'api_request', 'GET', '/images', '150.214.77.149', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '{"query":{"page":"10","limit":"20"}}', '2026-06-29 08:31:13');

CREATE TABLE `user_roles` (
  `user_id` bigint(20) unsigned NOT NULL,
  `role_id` smallint(5) unsigned NOT NULL,
  `assigned_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`user_id`,`role_id`),
  KEY `fk_user_roles_role` (`role_id`),
  CONSTRAINT `fk_user_roles_role` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`),
  CONSTRAINT `fk_user_roles_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `user_roles` (`user_id`, `role_id`, `assigned_at`) VALUES
(1, 1, '2026-06-02 10:08:14'),
(1, 2, '2026-06-02 10:08:14'),
(1, 3, '2026-06-02 10:08:14'),
(2, 2, '2026-06-03 11:27:24'),
(3, 3, '2026-06-03 11:56:39'),
(3, 4, '2026-06-03 11:56:39'),
(4, 5, '2026-06-03 11:56:39'),
(5, 2, '2026-06-03 11:56:39'),
(6, 1, '2026-06-15 06:53:27'),
(6, 2, '2026-06-15 06:53:27'),
(6, 3, '2026-06-15 06:53:27'),
(6, 4, '2026-06-15 06:53:27'),
(6, 5, '2026-06-15 06:53:27'),
(7, 4, '2026-06-22 09:10:10'),
(8, 2, '2026-06-22 12:26:48');

CREATE TABLE `users` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `email` varchar(255) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `full_name` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `description` text DEFAULT NULL,
  `last_login_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_users_email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `users` (`id`, `email`, `password_hash`, `full_name`, `is_active`, `description`, `last_login_at`, `created_at`, `updated_at`) VALUES
(1, 'admin@example.com', '$2b$12$w7W8MkBGkI6yVWzpyKbVXuz2Aq1Gcnvm.RiQ4k7aE/MBsRYBDnT5y', 'Miguel Admin', 1, NULL, '2026-06-29 08:15:56', '2026-06-02 10:07:45', '2026-06-29 08:15:56'),
(2, 'yago@ejemplo.com', '$2y$10$qrDVhZBIhKnk04IuT2D26ORRwh3Cv4vdZMPzV54yPt38ahG25tW7C', 'Yago', 1, NULL, NULL, '2026-06-03 11:27:24', '2026-06-03 11:27:24'),
(3, 'subir@ejemplo.com', '$2y$10$9pHvJzQY10FJudBAq66v5ubrSbjK2Q1mOnMcWaVbnnxooWOBDSVcu', 'User Subir', 1, NULL, NULL, '2026-06-03 11:56:28', '2026-06-03 11:56:39'),
(4, 'publi@ejemplo.com', '$2y$10$9pHvJzQY10FJudBAq66v5ubrSbjK2Q1mOnMcWaVbnnxooWOBDSVcu', 'User Publi', 1, NULL, NULL, '2026-06-03 11:56:28', '2026-06-03 11:56:39'),
(5, 'inve@ejemplo.com', '$2y$10$9pHvJzQY10FJudBAq66v5ubrSbjK2Q1mOnMcWaVbnnxooWOBDSVcu', 'User Inve', 1, NULL, NULL, '2026-06-03 11:56:28', '2026-06-03 11:56:39'),
(6, 'test2@example.com', '$2y$10$J5mDc92tnPK5nPEKpN5bK.vlJvUhxUUjFNm9iY5bKiSWLscnUS8sG', 'VaSiendoHoraDeAplicarCiber', 1, NULL, NULL, '2026-06-15 06:53:27', '2026-06-15 06:53:27'),
(7, 'pabloromo156@gmail.com', '$2y$10$Ok1n915Zgw3H2T2cFIAyJegQnbPLLtiXzLQOB/gcltSSXSiIRpro2', 'Pablo RG', 1, NULL, NULL, '2026-06-22 09:10:10', '2026-06-22 09:10:10'),
(8, 'josemiguel.mota@uca.es', '', 'Jose Miguel Mota Macias', 1, 'Necesito ver etiquetas', NULL, '2026-06-22 09:55:10', '2026-06-22 12:26:48');

SET FOREIGN_KEY_CHECKS=1;
