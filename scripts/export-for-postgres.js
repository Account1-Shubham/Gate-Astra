/**
 * SQLite → PostgreSQL Data Export Script
 * 
 * This script reads all data from the SQLite dev.db and generates:
 * 1. A SQL dump file that can be imported into PostgreSQL
 * 2. A JSON export of all data for backup purposes
 * 
 * Usage:
 *   node scripts/export-for-postgres.js
 * 
 * Then when PostgreSQL is ready:
 *   1. Update .env with PostgreSQL DATABASE_URL
 *   2. Update prisma/schema.prisma provider to "postgresql" 
 *   3. Run: npx prisma db push
 *   4. Run: node scripts/migrate.js
 */

const Database = require('better-sqlite3');
const fs = require('fs');
const path = require('path');

const dbPath = path.resolve(__dirname, '..', 'prisma', 'dev.db');

if (!fs.existsSync(dbPath)) {
  console.error('❌ prisma/dev.db not found!');
  process.exit(1);
}

const db = new Database(dbPath, { readonly: true });

function escapeSQL(val) {
  if (val === null || val === undefined) return 'NULL';
  if (typeof val === 'number') return String(val);
  if (typeof val === 'boolean') return val ? 'TRUE' : 'FALSE';
  return `'${String(val).replace(/'/g, "''")}'`;
}

function getTableData(tableName) {
  try {
    return db.prepare(`SELECT * FROM "${tableName}"`).all();
  } catch {
    return [];
  }
}

function generateInserts(tableName, rows) {
  if (rows.length === 0) return `-- No data in ${tableName}\n`;
  
  const columns = Object.keys(rows[0]);
  const colStr = columns.map(c => `"${c}"`).join(', ');
  
  let sql = `-- ${tableName} (${rows.length} rows)\n`;
  
  for (const row of rows) {
    const values = columns.map(col => {
      let val = row[col];
      // Convert SQLite booleans (0/1) to PostgreSQL booleans
      if (tableName === 'Subject' && col === 'isCommon') {
        return val === 1 || val === true ? 'TRUE' : 'FALSE';
      }
      if (tableName === 'Test' && col === 'isFullTest') {
        return val === 1 || val === true ? 'TRUE' : 'FALSE';
      }
      return escapeSQL(val);
    });
    sql += `INSERT INTO "${tableName}" (${colStr}) VALUES (${values.join(', ')}) ON CONFLICT DO NOTHING;\n`;
  }
  
  return sql + '\n';
}

console.log('\n🔄 Exporting SQLite data for PostgreSQL migration...\n');

const tables = [
  'User', 'Branch', 'Subject', 'Question', 
  'Test', 'TestQuestion', 'TestAttempt', 'Response', 'Feedback'
];

// Generate SQL dump
let sqlDump = `-- Gate Astra: SQLite → PostgreSQL Data Migration
-- Generated: ${new Date().toISOString()}
-- Source: prisma/dev.db
--
-- Instructions:
--   1. Set up PostgreSQL and update .env with the DATABASE_URL
--   2. Change prisma/schema.prisma provider to "postgresql"
--   3. Run: npx prisma db push
--   4. Run this SQL against your PostgreSQL database:
--      psql -U gate_user -d gate_astra -f scripts/pg_import.sql
--   OR use the migrate.js script instead (preferred)

BEGIN;

`;

// Generate JSON export
const jsonExport = {};

for (const table of tables) {
  const rows = getTableData(table);
  jsonExport[table] = rows;
  sqlDump += generateInserts(table, rows);
  console.log(`   📋 ${table}: ${rows.length} rows`);
}

// Add sequence resets for auto-increment columns
sqlDump += `-- Reset sequences for auto-increment columns\n`;
const seqTables = ['Branch', 'Subject', 'Question', 'TestQuestion', 'TestAttempt', 'Response', 'Feedback'];
for (const table of seqTables) {
  sqlDump += `SELECT setval(pg_get_serial_sequence('"${table}"', 'id'), COALESCE((SELECT MAX(id) FROM "${table}"), 0) + 1, false);\n`;
}

sqlDump += `\nCOMMIT;\n`;

// Write files
const sqlPath = path.resolve(__dirname, 'pg_import.sql');
const jsonPath = path.resolve(__dirname, 'db_export.json');

fs.writeFileSync(sqlPath, sqlDump, 'utf-8');
fs.writeFileSync(jsonPath, JSON.stringify(jsonExport, null, 2), 'utf-8');

db.close();

console.log(`\n✅ Export complete!`);
console.log(`   SQL dump:  scripts/pg_import.sql`);
console.log(`   JSON dump: scripts/db_export.json`);
console.log(`\n📖 Next steps to migrate to PostgreSQL:`);
console.log(`   1. Install PostgreSQL (locally or use Docker/cloud)`);
console.log(`   2. Update .env: DATABASE_URL="postgresql://user:pass@host:5432/gate_astra"`);
console.log(`   3. Update prisma/schema.prisma: provider = "postgresql"`);
console.log(`   4. Add back the enum Role { USER ADMIN } in schema`);
console.log(`   5. Run: npx prisma db push`);
console.log(`   6. Run: npm run migrate:data`);
console.log(`   (or import the SQL: psql -f scripts/pg_import.sql)\n`);
