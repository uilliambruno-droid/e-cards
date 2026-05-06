CREATE OR REPLACE VIEW vw_monster_cards AS
SELECT
    c.id AS cardId,
    c.cardName,
    mt.typeName AS monsterType,
    c.attribute,
    c.level,
    c.rankValue,
    c.linkRating,
    c.atk,
    c.def,
    col.collectionSetName,
    c.rarity,
    c.cardNumber
FROM tbl_cards c
INNER JOIN tbl_cardtypes ct ON ct.id = c.cardtype_id
LEFT JOIN tbl_monstertypes mt ON mt.id = c.monstertype_id
INNER JOIN tbl_collections col ON col.id = c.collection_id
WHERE ct.typeName = 'Monster';
