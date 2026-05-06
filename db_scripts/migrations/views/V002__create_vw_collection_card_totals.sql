CREATE OR REPLACE VIEW vw_collection_card_totals AS
SELECT
    col.id AS collectionId,
    col.collectionSetName,
    col.releaseDate,
    COUNT(c.id) AS totalCards,
    SUM(CASE WHEN ct.typeName = 'Monster' THEN 1 ELSE 0 END) AS totalMonsters,
    SUM(CASE WHEN ct.typeName = 'Spell' THEN 1 ELSE 0 END) AS totalSpells,
    SUM(CASE WHEN ct.typeName = 'Trap' THEN 1 ELSE 0 END) AS totalTraps
FROM tbl_collections col
LEFT JOIN tbl_cards c ON c.collection_id = col.id
LEFT JOIN tbl_cardtypes ct ON ct.id = c.cardtype_id
GROUP BY col.id, col.collectionSetName, col.releaseDate;
