-- 管理画面（github.com/o-ga09/mh-api-admin）用の抽出ジョブのテーブル。素材（media_asset）1 件に対する抽出の状態を持つ。
-- 抽出した候補は staging_item へ登録され、staging_item.job_id にこのジョブの id の 10 進文字列が入る。
-- 外部キーは張らない（add-admin-tables と同じ方針）。

-- +migrate Up
CREATE TABLE IF NOT EXISTS `extraction_job` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `media_id` bigint unsigned NOT NULL,
  `resource` varchar(64) NOT NULL,
  `note` varchar(500) DEFAULT NULL,
  `status` enum('uploaded','extracting','extracted','failed') NOT NULL DEFAULT 'uploaded',
  `model` varchar(100) NOT NULL,
  `attempts` int NOT NULL DEFAULT 0,
  `failure_reason` varchar(1000) DEFAULT NULL,
  `candidates` int NOT NULL DEFAULT 0,
  `input_tokens` bigint DEFAULT NULL,
  `output_tokens` bigint DEFAULT NULL,
  `heartbeat_at` datetime(3) DEFAULT NULL,
  `started_at` datetime(3) DEFAULT NULL,
  `finished_at` datetime(3) DEFAULT NULL,
  `created_by_email` varchar(255) NOT NULL,
  `created_at` datetime(3) NOT NULL,
  `updated_at` datetime(3) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_extraction_job_media` (`media_id`),
  KEY `idx_extraction_job_status` (`status`, `created_at`),
  KEY `idx_extraction_job_started` (`started_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- +migrate Down
DROP TABLE IF EXISTS `extraction_job`;
