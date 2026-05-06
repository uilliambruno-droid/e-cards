CREATE TABLE IF NOT EXISTS tbl_cards (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    collection_id INT UNSIGNED NOT NULL,
    cardtype_id INT UNSIGNED NOT NULL,
    monstertype_id INT UNSIGNED NULL,
    cardName VARCHAR(120) NOT NULL,
    attribute VARCHAR(20) NULL,
    level TINYINT UNSIGNED NULL,
    rankValue TINYINT UNSIGNED NULL,
    linkRating TINYINT UNSIGNED NULL,
    atk SMALLINT UNSIGNED NULL,
    def SMALLINT UNSIGNED NULL,
    description TEXT NULL,
    cardNumber VARCHAR(40) NULL,
    rarity VARCHAR(40) NULL,
    imagePath VARCHAR(255) NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_tbl_cards_collection_id (collection_id),
    INDEX idx_tbl_cards_cardtype_id (cardtype_id),
    INDEX idx_tbl_cards_monstertype_id (monstertype_id),
    INDEX idx_tbl_cards_card_name (cardName),
    CONSTRAINT fk_tbl_cards_collection
        FOREIGN KEY (collection_id)
        REFERENCES tbl_collections (id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_tbl_cards_cardtype
        FOREIGN KEY (cardtype_id)
        REFERENCES tbl_cardtypes (id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_tbl_cards_monstertype
        FOREIGN KEY (monstertype_id)
        REFERENCES tbl_monstertypes (id)
        ON UPDATE CASCADE
        ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
