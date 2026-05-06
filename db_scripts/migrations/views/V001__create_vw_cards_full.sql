CREATE OR REPLACE VIEW vw_cards_full AS
SELECT
    c.id AS cardId,
    c.cardName,
    ct.typeName AS cardType,
    mt.typeName AS monsterType,
    col.id AS collectionId,
    col.collectionSetName,
    col.releaseDate,
    c.attribute,
    c.level,
    c.rankValue,
    c.linkRating,
    c.atk,
    c.def,
    c.cardNumber,
    c.rarity,
    c.imagePath,
    c.description,
    c.created_at,
    c.updated_at
FROM tbl_cards c
INNER JOIN tbl_collections col ON col.id = c.collection_id
INNER JOIN tbl_cardtypes ct ON ct.id = c.cardtype_id
LEFT JOIN tbl_monstertypes mt ON mt.id = c.monstertype_id;
