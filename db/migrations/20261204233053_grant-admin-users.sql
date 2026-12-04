-- 管理画面（github.com/o-ga09/mh-api-admin）の Read / Write 用 MySQL ユーザーと権限（ADR-0003）。
-- Read:  この DB への SELECT のみ。
-- Write: この DB への SELECT / INSERT / UPDATE（削除は deleted_at による論理削除なので DELETE は与えない）。
-- DDL 権限は与えない。
--
-- パスワードは Git に入れられないため、ユーザーは「誰も知らないランダムなパスワード」で作る（既にあれば何もしない）。
-- 実際のパスワードは、管理者が一度だけ設定する（ALTER USER 'mh_admin_read'@'%' IDENTIFIED BY '...'; write も同様）。
-- 対象の DB は接続中の DB（DATABASE()）。実行ユーザーに CREATE USER と GRANT OPTION が必要。
-- ホスト部は '%'。絞る場合は管理者が ALTER / REVOKE / GRANT で調整する。

-- +migrate Up
CREATE USER IF NOT EXISTS 'mh_admin_read'@'%' IDENTIFIED BY RANDOM PASSWORD;
CREATE USER IF NOT EXISTS 'mh_admin_write'@'%' IDENTIFIED BY RANDOM PASSWORD;

SET @sql = CONCAT('GRANT SELECT ON `', DATABASE(), '`.* TO ''mh_admin_read''@''%''');
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

SET @sql = CONCAT('GRANT SELECT, INSERT, UPDATE ON `', DATABASE(), '`.* TO ''mh_admin_write''@''%''');
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- +migrate Down
-- ユーザー自体は消さない（パスワードを設定済みの可能性があるため）。権限だけ戻す。
SET @sql = CONCAT('REVOKE SELECT ON `', DATABASE(), '`.* FROM ''mh_admin_read''@''%''');
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

SET @sql = CONCAT('REVOKE SELECT, INSERT, UPDATE ON `', DATABASE(), '`.* FROM ''mh_admin_write''@''%''');
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;
