-- 管理画面（github.com/o-ga09/mh-api-admin）の抽出ジョブに、ストリーミング抽出の途中状態を持たせる。
-- 登録フォームの欄を、抽出の進行に合わせてリアルタイムに埋めるため（docs/05-extract-streaming-form.md）。
--   progress_sec    動画内で最後に読み取った位置（秒）。画像・動画以外は NULL
--   partial_result  確定済みの項目・候補（JSON）。抽出中だけ書き、完了後は staging_item が正になる
--   progress_at     progress_sec / partial_result を最後に更新した時刻（SSE の差分検知用）
-- 外部キーは張らない（add-admin-tables と同じ方針）。

-- +migrate Up
ALTER TABLE `extraction_job`
  ADD COLUMN `progress_sec` double DEFAULT NULL AFTER `candidates`,
  ADD COLUMN `partial_result` json DEFAULT NULL AFTER `progress_sec`,
  ADD COLUMN `progress_at` datetime(3) DEFAULT NULL AFTER `partial_result`;

-- +migrate Down
ALTER TABLE `extraction_job`
  DROP COLUMN `progress_at`,
  DROP COLUMN `partial_result`,
  DROP COLUMN `progress_sec`;
