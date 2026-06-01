-- Inventario Exceso QA
-- Las tablas reales se crean idempotentemente desde MESILSANLOCAL:
-- app/api/pda/excess_inventory.py:init_excess_inventory_tables()
--
-- Este archivo documenta el schema esperado para revision manual.

CREATE TABLE IF NOT EXISTS qa_exceso_inventario_piezas (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  scan_code VARCHAR(160) NOT NULL,
  raw_code TEXT NULL,
  part_number VARCHAR(64) NOT NULL,
  quantity INT NOT NULL DEFAULT 1,
  catalog_id BIGINT UNSIGNED NULL,
  shipping_inventory_id BIGINT UNSIGNED NULL,
  source_return_id BIGINT UNSIGNED NULL,
  product_model VARCHAR(180) NULL,
  description VARCHAR(255) NULL,
  customer VARCHAR(120) NULL,
  zone_code VARCHAR(60) NULL,
  status ENUM('active', 'cancelled') NOT NULL DEFAULT 'active',
  registered_by_user_id INT NULL,
  registered_by VARCHAR(120) NULL,
  device_id VARCHAR(80) NULL,
  notes TEXT NULL,
  scanned_at DATETIME NOT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_excess_piece_scan_code (scan_code),
  KEY idx_excess_piece_part_number (part_number),
  KEY idx_excess_piece_status (status),
  KEY idx_excess_piece_scanned_at (scanned_at),
  KEY idx_excess_piece_registered_by (registered_by_user_id),
  KEY idx_excess_piece_source_return (source_return_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS qa_exceso_movimientos (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  piece_id BIGINT UNSIGNED NOT NULL,
  scan_code VARCHAR(160) NOT NULL,
  movement_type ENUM('entry', 'cancel') NOT NULL DEFAULT 'entry',
  part_number VARCHAR(64) NOT NULL,
  quantity INT NOT NULL DEFAULT 1,
  registered_by_user_id INT NULL,
  registered_by VARCHAR(120) NULL,
  device_id VARCHAR(80) NULL,
  notes TEXT NULL,
  movement_at DATETIME NOT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  KEY idx_excess_mov_piece (piece_id),
  KEY idx_excess_mov_scan_code (scan_code),
  KEY idx_excess_mov_part_number (part_number),
  KEY idx_excess_mov_movement_at (movement_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
