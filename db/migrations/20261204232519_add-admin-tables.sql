-- 管理画面（github.com/o-ga09/mh-api-admin）用のテーブル。ステージング・監査・素材（R2 のオブジェクト）のメタデータ。
-- 管理画面は同じ DB を使い、MH-API 本体の API は参照しない。

-- +migrate Up
CREATE TABLE IF NOT EXISTS `audit_log` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `at` datetime(3) NOT NULL,
  `actor_sub` varchar(255) NOT NULL,
  `actor_email` varchar(255) NOT NULL,
  `table_name` varchar(64) NOT NULL,
  `primary_key` varchar(64) NOT NULL,
  `operation` enum('create','update','delete') NOT NULL,
  `staging_id` bigint unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_audit_log_at` (`at`),
  KEY `idx_audit_log_table` (`table_name`, `primary_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `media_asset` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `kind` enum('image','video') NOT NULL,
  `object_key` varchar(255) NOT NULL,
  `filename` varchar(255) NOT NULL,
  `content_type` varchar(100) NOT NULL,
  `size_bytes` bigint unsigned NOT NULL,
  `created_by_email` varchar(255) NOT NULL,
  `created_at` datetime(3) NOT NULL,
  `updated_at` datetime(3) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_media_asset_object_key` (`object_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `staging_item` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `job_id` varchar(64) NOT NULL DEFAULT '',
  `media_id` bigint unsigned DEFAULT NULL,
  `resource` varchar(64) NOT NULL,
  `operation` enum('create','update') NOT NULL DEFAULT 'create',
  `target_id` bigint unsigned DEFAULT NULL,
  `extracted` json NOT NULL,
  `corrected` json DEFAULT NULL,
  `validation_errors` json DEFAULT NULL,
  `status` enum('pending','registered','rejected') NOT NULL DEFAULT 'pending',
  `reject_reason` varchar(500) DEFAULT NULL,
  `reviewed_by_sub` varchar(255) DEFAULT NULL,
  `reviewed_by_email` varchar(255) DEFAULT NULL,
  `reviewed_at` datetime(3) DEFAULT NULL,
  `applied_id` bigint unsigned DEFAULT NULL,
  `created_at` datetime(3) NOT NULL,
  `updated_at` datetime(3) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_staging_item_status` (`status`, `created_at`),
  KEY `idx_staging_item_job` (`job_id`),
  KEY `idx_staging_item_media` (`media_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- +migrate Down
DROP TABLE IF EXISTS `staging_item`;
DROP TABLE IF EXISTS `media_asset`;
DROP TABLE IF EXISTS `audit_log`;
