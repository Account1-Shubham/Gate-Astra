require('dotenv').config();
const Database = require('better-sqlite3');
const { PrismaClient } = require('@prisma/client');
const fs = require('fs');
const path = require('path');

const prisma = new PrismaClient();

async function main() {
  const dbPath = path.resolve(process.cwd(), 'prisma', 'dev.db');
  console.log(`\n🔄 Starting migration from SQLite → PostgreSQL`);
  console.log(`   SQLite: ${dbPath}`);
  console.log(`   PostgreSQL: ${process.env.DATABASE_URL?.replace(/:[^:@]+@/, ':****@')}\n`);
  
  if (!fs.existsSync(dbPath)) {
    console.error('❌ prisma/dev.db not found!');
    process.exit(1);
  }

  const db = new Database(dbPath, { readonly: true });

  // Helper: get table names that exist in SQLite
  const sqliteTables = db.prepare(
    "SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%' AND name NOT LIKE '_prisma_%'"
  ).all().map(r => r.name);
  console.log(`📋 Found SQLite tables: ${sqliteTables.join(', ')}\n`);

  // 1. Users
  if (sqliteTables.includes('User')) {
    console.log("👤 Migrating User...");
    const users = db.prepare('SELECT * FROM User').all();
    let count = 0;
    for (const user of users) {
      try {
        const data = {
          id: user.id,
          name: user.name,
          email: user.email,
          password: user.password,
          role: user.role || 'USER',
          createdAt: user.createdAt ? new Date(user.createdAt) : new Date(),
        };
        await prisma.user.upsert({ where: { id: user.id }, create: data, update: data });
        count++;
      } catch (err) {
        console.warn(`   ⚠ Skipped user ${user.email}: ${err.message}`);
      }
    }
    console.log(`   ✅ Migrated ${count}/${users.length} users`);
  }

  // 2. Branch
  if (sqliteTables.includes('Branch')) {
    console.log("🌿 Migrating Branch...");
    const branches = db.prepare('SELECT * FROM Branch').all();
    let count = 0;
    for (const branch of branches) {
      try {
        const data = { id: branch.id, name: branch.name, code: branch.code };
        await prisma.branch.upsert({ where: { id: branch.id }, create: data, update: data });
        count++;
      } catch (err) {
        console.warn(`   ⚠ Skipped branch ${branch.code}: ${err.message}`);
      }
    }
    console.log(`   ✅ Migrated ${count}/${branches.length} branches`);
  }

  // 3. Subject
  if (sqliteTables.includes('Subject')) {
    console.log("📚 Migrating Subject...");
    const subjects = db.prepare('SELECT * FROM Subject').all();
    let count = 0;
    for (const subject of subjects) {
      try {
        const data = {
          id: subject.id,
          name: subject.name,
          code: subject.code,
          branchId: subject.branchId || null,
          isCommon: subject.isCommon === 1 || subject.isCommon === true,
        };
        await prisma.subject.upsert({ where: { id: subject.id }, create: data, update: data });
        count++;
      } catch (err) {
        console.warn(`   ⚠ Skipped subject ${subject.code}: ${err.message}`);
      }
    }
    console.log(`   ✅ Migrated ${count}/${subjects.length} subjects`);
  }

  // 4. Question
  if (sqliteTables.includes('Question')) {
    console.log("❓ Migrating Question...");
    const questions = db.prepare('SELECT * FROM Question').all();
    let count = 0;
    for (const q of questions) {
      try {
        const data = { ...q };
        // Ensure numeric fields are correct types
        if (data.negativeMarks !== undefined) data.negativeMarks = parseFloat(data.negativeMarks) || 0;
        if (data.numericalAnswer !== undefined && data.numericalAnswer !== null) data.numericalAnswer = parseFloat(data.numericalAnswer);
        if (data.numericalRangeLow !== undefined && data.numericalRangeLow !== null) data.numericalRangeLow = parseFloat(data.numericalRangeLow);
        if (data.numericalRangeHigh !== undefined && data.numericalRangeHigh !== null) data.numericalRangeHigh = parseFloat(data.numericalRangeHigh);
        await prisma.question.upsert({ where: { id: q.id }, create: data, update: data });
        count++;
      } catch (err) {
        console.warn(`   ⚠ Skipped question ${q.id}: ${err.message}`);
      }
    }
    console.log(`   ✅ Migrated ${count}/${questions.length} questions`);
  }

  // 5. Test
  if (sqliteTables.includes('Test')) {
    console.log("📝 Migrating Test...");
    const tests = db.prepare('SELECT * FROM Test').all();
    let count = 0;
    for (const t of tests) {
      try {
        const data = {
          id: t.id,
          title: t.title,
          creatorId: t.creatorId,
          duration: t.duration,
          isFullTest: t.isFullTest === 1 || t.isFullTest === true,
          createdAt: t.createdAt ? new Date(t.createdAt) : new Date(),
        };
        await prisma.test.upsert({ where: { id: t.id }, create: data, update: data });
        count++;
      } catch (err) {
        console.warn(`   ⚠ Skipped test ${t.id}: ${err.message}`);
      }
    }
    console.log(`   ✅ Migrated ${count}/${tests.length} tests`);
  }

  // 6. TestQuestion
  if (sqliteTables.includes('TestQuestion')) {
    console.log("📋 Migrating TestQuestion...");
    const testQuestions = db.prepare('SELECT * FROM TestQuestion').all();
    let count = 0;
    for (const tq of testQuestions) {
      try {
        const data = { id: tq.id, testId: tq.testId, questionId: tq.questionId, order: tq.order };
        await prisma.testQuestion.upsert({ where: { id: tq.id }, create: data, update: data });
        count++;
      } catch (err) {
        console.warn(`   ⚠ Skipped testQuestion ${tq.id}: ${err.message}`);
      }
    }
    console.log(`   ✅ Migrated ${count}/${testQuestions.length} test questions`);
  }

  // 7. TestAttempt
  if (sqliteTables.includes('TestAttempt')) {
    console.log("🎯 Migrating TestAttempt...");
    const testAttempts = db.prepare('SELECT * FROM TestAttempt').all();
    let count = 0;
    for (const ta of testAttempts) {
      try {
        const data = {
          id: ta.id,
          testId: ta.testId,
          userId: ta.userId,
          startedAt: ta.startedAt ? new Date(ta.startedAt) : new Date(),
          submittedAt: ta.submittedAt ? new Date(ta.submittedAt) : null,
          score: ta.score !== null && ta.score !== undefined ? parseFloat(ta.score) : null,
          totalMarks: ta.totalMarks !== null && ta.totalMarks !== undefined ? parseFloat(ta.totalMarks) : null,
        };
        await prisma.testAttempt.upsert({ where: { id: ta.id }, create: data, update: data });
        count++;
      } catch (err) {
        console.warn(`   ⚠ Skipped testAttempt ${ta.id}: ${err.message}`);
      }
    }
    console.log(`   ✅ Migrated ${count}/${testAttempts.length} test attempts`);
  }

  // 8. Response
  if (sqliteTables.includes('Response')) {
    console.log("💬 Migrating Response...");
    const responses = db.prepare('SELECT * FROM Response').all();
    let count = 0;
    for (const r of responses) {
      try {
        const data = {
          id: r.id,
          attemptId: r.attemptId,
          questionId: r.questionId,
          selectedOption: r.selectedOption || null,
          selectedOptions: r.selectedOptions || null,
          numericalAnswer: r.numericalAnswer !== null && r.numericalAnswer !== undefined ? parseFloat(r.numericalAnswer) : null,
          marksAwarded: parseFloat(r.marksAwarded) || 0,
        };
        await prisma.response.upsert({ where: { id: r.id }, create: data, update: data });
        count++;
      } catch (err) {
        console.warn(`   ⚠ Skipped response ${r.id}: ${err.message}`);
      }
    }
    console.log(`   ✅ Migrated ${count}/${responses.length} responses`);
  }

  // 9. Feedback
  if (sqliteTables.includes('Feedback')) {
    console.log("⭐ Migrating Feedback...");
    const feedbacks = db.prepare('SELECT * FROM Feedback').all();
    let count = 0;
    for (const f of feedbacks) {
      try {
        const data = {
          id: f.id,
          userId: f.userId,
          testId: f.testId || null,
          rating: f.rating,
          comments: f.comments || null,
          createdAt: f.createdAt ? new Date(f.createdAt) : new Date(),
        };
        await prisma.feedback.upsert({ where: { id: f.id }, create: data, update: data });
        count++;
      } catch (err) {
        console.warn(`   ⚠ Skipped feedback ${f.id}: ${err.message}`);
      }
    }
    console.log(`   ✅ Migrated ${count}/${feedbacks.length} feedbacks`);
  }

  // Update sequences for autoincremented integer IDs in PostgreSQL
  console.log("\n🔢 Updating PostgreSQL sequences...");
  const tablesWithSerialId = ['Branch', 'Subject', 'Question', 'TestQuestion', 'TestAttempt', 'Response', 'Feedback'];
  for (const table of tablesWithSerialId) {
    try {
      await prisma.$executeRawUnsafe(
        `SELECT setval(pg_get_serial_sequence('"${table}"', 'id'), COALESCE((SELECT MAX(id) FROM "${table}"), 0) + 1, false);`
      );
      console.log(`   ✅ ${table} sequence updated`);
    } catch (err) {
      console.warn(`   ⚠ Could not update sequence for ${table}: ${err.message}`);
    }
  }

  db.close();
  console.log("\n🎉 Migration complete!\n");
}

main()
  .catch(e => {
    console.error('\n❌ MIGRATION FAILED:', e.message || e);
    process.exit(1);
  })
  .finally(async () => {
    await prisma.$disconnect();
  });
