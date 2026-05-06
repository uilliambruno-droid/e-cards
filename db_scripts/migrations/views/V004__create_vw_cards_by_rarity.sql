CREATE OR REPLACE VIEW vw_cards_by_rarity AS
SELECT
    c.rarity,
    COUNT(*) AS totalCards,
    COUNT(DISTINCT c.collection_id) AS collectionsCount
FROM tbl_cards c
GROUP BY c.rarity;
