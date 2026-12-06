<?php
require_once dirname(__FILE__) . '/Config.php';

class Schema
{
    public static function ensure()
    {
        $pdo = new PDO('mysql:host=' . Config::get('DB') . ';charset=utf8', 'root', '', array(
            PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
        ));
        $pdo->exec('CREATE DATABASE IF NOT EXISTS ' . Config::ADMIN_DB . ' DEFAULT CHARSET utf8');
        $pdo->exec('USE ' . Config::ADMIN_DB);
        $pdo->exec("CREATE TABLE IF NOT EXISTS admin_user (
            id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
            username VARCHAR(32) NOT NULL,
            password_hash VARCHAR(255) NOT NULL,
            created_at INT UNSIGNED NOT NULL,
            last_login_at INT UNSIGNED NULL,
            failed_count INT UNSIGNED NOT NULL DEFAULT 0,
            locked_until INT UNSIGNED NOT NULL DEFAULT 0,
            UNIQUE KEY uk_username (username)
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8");
        $pdo->exec("CREATE TABLE IF NOT EXISTS admin_log (
            id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
            created_at INT UNSIGNED NOT NULL,
            admin_username VARCHAR(32) NOT NULL,
            ip VARCHAR(45) NOT NULL,
            target_uid INT UNSIGNED NULL,
            target_name VARCHAR(64) NULL,
            action VARCHAR(64) NOT NULL,
            params TEXT NULL,
            before_value TEXT NULL,
            after_value TEXT NULL,
            result ENUM('ok','error','unconfirmed') NOT NULL,
            message VARCHAR(255) NULL,
            KEY idx_target_uid (target_uid),
            KEY idx_created_at (created_at)
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8");
        // Bảng tạo trước khi có kết quả 'unconfirmed' (đã gửi lệnh, chưa xác nhận): mở rộng ENUM một lần.
        $col = $pdo->query("SHOW COLUMNS FROM admin_log LIKE 'result'")->fetch(PDO::FETCH_ASSOC);
        if ($col && strpos($col['Type'], 'unconfirmed') === false) {
            $pdo->exec("ALTER TABLE admin_log MODIFY result ENUM('ok','error','unconfirmed') NOT NULL");
        }
        $pdo->exec("CREATE TABLE IF NOT EXISTS admin_session (
            id VARCHAR(64) NOT NULL PRIMARY KEY,
            data TEXT NOT NULL,
            updated_at INT UNSIGNED NOT NULL,
            KEY idx_updated_at (updated_at)
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8");
    }
}
