# Yu-Gi-Oh E-Cards Database Setup Guide

## Quick Start: phpMyAdmin Import

### Step 1: Create a New Database
1. Open **phpMyAdmin**
2. Click **"New"** in the left sidebar
3. Enter database name: `yugioh_cards` (or your preferred name)
4. Charset: **utf8mb4_unicode_ci**
5. Click **"Create"**

### Step 2: Import Tables (in order)
Import the following files in sequence via phpMyAdmin:
1. Select your database → **Import** tab
2. Import `db_scripts/tables/01_tbl_collections.sql`
3. Import `db_scripts/tables/02_tbl_cardtypes.sql`
4. Import `db_scripts/tables/03_tbl_monstertypes.sql`
5. Import `db_scripts/tables/04_tbl_cards.sql`

### Step 3: Import Seed Data (in order)
1. Stay in your database → **Import** tab
2. Import `db_scripts/seeds/01_insert_collections.sql`
3. Import `db_scripts/seeds/02_insert_cardtypes.sql`
4. Import `db_scripts/seeds/03_insert_monstertypes.sql`
5. Import `db_scripts/seeds/04_insert_cards.sql`

### Alternative: Command Line Import
If you prefer using the terminal, run these commands:

```bash
# Create database
mysql -u YOUR_USERNAME -p -e "CREATE DATABASE yugioh_cards CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"

# Import tables (in order)
mysql -u YOUR_USERNAME -p yugioh_cards < db_scripts/tables/01_tbl_collections.sql
mysql -u YOUR_USERNAME -p yugioh_cards < db_scripts/tables/02_tbl_cardtypes.sql
mysql -u YOUR_USERNAME -p yugioh_cards < db_scripts/tables/03_tbl_monstertypes.sql
mysql -u YOUR_USERNAME -p yugioh_cards < db_scripts/tables/04_tbl_cards.sql

# Import seed data (in order)
mysql -u YOUR_USERNAME -p yugioh_cards < db_scripts/seeds/01_insert_collections.sql
mysql -u YOUR_USERNAME -p yugioh_cards < db_scripts/seeds/02_insert_cardtypes.sql
mysql -u YOUR_USERNAME -p yugioh_cards < db_scripts/seeds/03_insert_monstertypes.sql
mysql -u YOUR_USERNAME -p yugioh_cards < db_scripts/seeds/04_insert_cards.sql
```

Replace `YOUR_USERNAME` with your MySQL username.

---

## File Structure

```
db_scripts/
├── tables/
│   ├── 01_tbl_collections.sql       (Create tbl_collections)
│   ├── 02_tbl_cardtypes.sql         (Create tbl_cardtypes)
│   ├── 03_tbl_monstertypes.sql      (Create tbl_monstertypes)
│   └── 04_tbl_cards.sql             (Create tbl_cards with FKs)
├── seeds/
│   ├── 01_insert_collections.sql    (Insert collection data)
│   ├── 02_insert_cardtypes.sql      (Insert card types)
│   ├── 03_insert_monstertypes.sql   (Insert monster types)
│   └── 04_insert_cards.sql          (Insert 50 cards)
└── create_tables.sql                (Legacy: combined all tables)
```

---

### Tables Created

**tbl_collections** — Collection/Set information
- `id` (PK)
- `collectionSetName` — Name of the card set
- `releaseDate` — Release date
- Timestamps (created_at, updated_at)

**tbl_cardtypes** — Lookup table for card types
- `id` (PK)
- `typeName` — Monster, Spell, or Trap
- Pre-populated with 3 types

**tbl_monstertypes** — Lookup table for monster types
- `id` (PK)
- `typeName` — Warrior, Dragon, Spellcaster, etc.
- Pre-populated with 19 types

**tbl_cards** — Main card table
- `id` (PK, BIGINT)
- `collection_id` (FK → tbl_collections)
- `cardtype_id` (FK → tbl_cardtypes)
- `monstertype_id` (FK → tbl_monstertypes, nullable)
- Card attributes: `cardName`, `attribute`, `level`, `atk`, `def`, etc.
- Timestamps

### Foreign Key Relationships
- `tbl_cards.collection_id` → `tbl_collections.id` (ON UPDATE CASCADE, ON DELETE RESTRICT)
- `tbl_cards.cardtype_id` → `tbl_cardtypes.id` (ON UPDATE CASCADE, ON DELETE RESTRICT)
- `tbl_cards.monstertype_id` → `tbl_monstertypes.id` (ON UPDATE CASCADE, ON DELETE SET NULL)

---

## Sample Data

**50 Famous Yu-Gi-Oh Cards** pre-loaded, including:
- Blue-Eyes White Dragon
- Red-Eyes Black Dragon
- Dark Magician
- Stardust Dragon
- Black Rose Dragon
- And 45+ more legendary cards

All cards linked to the "Yu-Gi-Oh! Monster of Duel" collection.

---

## Verifying the Setup

After import, run these queries in phpMyAdmin to verify:

```sql
-- Check collections
SELECT * FROM tbl_collections;

-- Check card types
SELECT * FROM tbl_cardtypes;

-- Check monster types
SELECT * FROM tbl_monstertypes;

-- Check cards with joins
SELECT 
    c.cardName,
    ct.typeName AS cardType,
    mt.typeName AS monsterType,
    c.attribute,
    c.level,
    c.atk,
    c.def
FROM tbl_cards c
LEFT JOIN tbl_cardtypes ct ON c.cardtype_id = ct.id
LEFT JOIN tbl_monstertypes mt ON c.monstertype_id = mt.id
LIMIT 10;
```

---

## Next Steps

- Add more cards to `db_scripts/seeds/cards.sql` and re-import
- Create Web UI to browse/manage cards
- Add user authentication for collection tracking
