const { PrismaClient } = require('@prisma/client');
const bcrypt = require('bcryptjs');
const prisma = new PrismaClient();

async function main() {
  console.log('🌱 Seeding database...');

  // ========== BRANCHES ==========
  const branches = await Promise.all([
    prisma.branch.upsert({ where: { code: 'CS' }, update: {}, create: { name: 'Computer Science & IT', code: 'CS' } }),
    prisma.branch.upsert({ where: { code: 'EC' }, update: {}, create: { name: 'Electronics & Communication', code: 'EC' } }),
    prisma.branch.upsert({ where: { code: 'EE' }, update: {}, create: { name: 'Electrical Engineering', code: 'EE' } }),
    prisma.branch.upsert({ where: { code: 'ME' }, update: {}, create: { name: 'Mechanical Engineering', code: 'ME' } }),
    prisma.branch.upsert({ where: { code: 'CE' }, update: {}, create: { name: 'Civil Engineering', code: 'CE' } }),
    prisma.branch.upsert({ where: { code: 'IN' }, update: {}, create: { name: 'Instrumentation Engineering', code: 'IN' } }),
  ]);
  console.log(`✅ Created ${branches.length} branches`);

  const [cs, ec, ee, me, ce, inst] = branches;

  // ========== SUBJECTS ==========
  // General Aptitude — common to ALL branches
  const ga = await prisma.subject.upsert({ where: { code: 'GA' }, update: {}, create: { name: 'General Aptitude', code: 'GA', isCommon: true } });

  // CS Subjects (Official GATE CS Syllabus)
  const csSubjects = await Promise.all([
    prisma.subject.upsert({ where: { code: 'EMATH' }, update: {}, create: { name: 'Engineering Mathematics', code: 'EMATH', branchId: cs.id } }),
    prisma.subject.upsert({ where: { code: 'DL' }, update: {}, create: { name: 'Digital Logic', code: 'DL', branchId: cs.id } }),
    prisma.subject.upsert({ where: { code: 'COA' }, update: {}, create: { name: 'Computer Organization and Architecture', code: 'COA', branchId: cs.id } }),
    prisma.subject.upsert({ where: { code: 'PDS' }, update: {}, create: { name: 'Programming and Data Structures', code: 'PDS', branchId: cs.id } }),
    prisma.subject.upsert({ where: { code: 'ALGO' }, update: {}, create: { name: 'Algorithms', code: 'ALGO', branchId: cs.id } }),
    prisma.subject.upsert({ where: { code: 'TOC' }, update: {}, create: { name: 'Theory of Computation', code: 'TOC', branchId: cs.id } }),
    prisma.subject.upsert({ where: { code: 'CD' }, update: {}, create: { name: 'Compiler Design', code: 'CD', branchId: cs.id } }),
    prisma.subject.upsert({ where: { code: 'OS' }, update: {}, create: { name: 'Operating System', code: 'OS', branchId: cs.id } }),
    prisma.subject.upsert({ where: { code: 'DBMS' }, update: {}, create: { name: 'Databases', code: 'DBMS', branchId: cs.id } }),
    prisma.subject.upsert({ where: { code: 'CN' }, update: {}, create: { name: 'Computer Networks', code: 'CN', branchId: cs.id } }),
  ]);

  // EC Subjects
  const ecSubjects = await Promise.all([
    prisma.subject.upsert({ where: { code: 'SS' }, update: {}, create: { name: 'Signals & Systems', code: 'SS', branchId: ec.id } }),
    prisma.subject.upsert({ where: { code: 'EDC' }, update: {}, create: { name: 'Electronic Devices & Circuits', code: 'EDC', branchId: ec.id } }),
    prisma.subject.upsert({ where: { code: 'AC' }, update: {}, create: { name: 'Analog Circuits', code: 'AC', branchId: ec.id } }),
    prisma.subject.upsert({ where: { code: 'DC' }, update: {}, create: { name: 'Digital Circuits', code: 'DC', branchId: ec.id } }),
    prisma.subject.upsert({ where: { code: 'COMM' }, update: {}, create: { name: 'Communication Systems', code: 'COMM', branchId: ec.id } }),
    prisma.subject.upsert({ where: { code: 'CTRL' }, update: {}, create: { name: 'Control Systems', code: 'CTRL', branchId: ec.id } }),
    prisma.subject.upsert({ where: { code: 'EMT' }, update: {}, create: { name: 'Electromagnetic Theory', code: 'EMT', branchId: ec.id } }),
  ]);

  // EE Subjects
  await Promise.all([
    prisma.subject.upsert({ where: { code: 'PS' }, update: {}, create: { name: 'Power Systems', code: 'PS', branchId: ee.id } }),
    prisma.subject.upsert({ where: { code: 'EM' }, update: {}, create: { name: 'Electric Machines', code: 'EM', branchId: ee.id } }),
    prisma.subject.upsert({ where: { code: 'PE' }, update: {}, create: { name: 'Power Electronics', code: 'PE', branchId: ee.id } }),
    prisma.subject.upsert({ where: { code: 'CTEE' }, update: {}, create: { name: 'Control Systems', code: 'CTEE', branchId: ee.id } }),
    prisma.subject.upsert({ where: { code: 'NAEE' }, update: {}, create: { name: 'Network Analysis', code: 'NAEE', branchId: ee.id } }),
  ]);

  // ME Subjects
  await Promise.all([
    prisma.subject.upsert({ where: { code: 'TD' }, update: {}, create: { name: 'Thermodynamics', code: 'TD', branchId: me.id } }),
    prisma.subject.upsert({ where: { code: 'FM' }, update: {}, create: { name: 'Fluid Mechanics', code: 'FM', branchId: me.id } }),
    prisma.subject.upsert({ where: { code: 'SOM' }, update: {}, create: { name: 'Strength of Materials', code: 'SOM', branchId: me.id } }),
    prisma.subject.upsert({ where: { code: 'MD' }, update: {}, create: { name: 'Machine Design', code: 'MD', branchId: me.id } }),
    prisma.subject.upsert({ where: { code: 'HT' }, update: {}, create: { name: 'Heat Transfer', code: 'HT', branchId: me.id } }),
  ]);

  // CE Subjects
  await Promise.all([
    prisma.subject.upsert({ where: { code: 'SA' }, update: {}, create: { name: 'Structural Analysis', code: 'SA', branchId: ce.id } }),
    prisma.subject.upsert({ where: { code: 'GT' }, update: {}, create: { name: 'Geotechnical Engineering', code: 'GT', branchId: ce.id } }),
    prisma.subject.upsert({ where: { code: 'WR' }, update: {}, create: { name: 'Water Resources', code: 'WR', branchId: ce.id } }),
    prisma.subject.upsert({ where: { code: 'ENV' }, update: {}, create: { name: 'Environmental Engineering', code: 'ENV', branchId: ce.id } }),
    prisma.subject.upsert({ where: { code: 'TE' }, update: {}, create: { name: 'Transportation Engineering', code: 'TE', branchId: ce.id } }),
  ]);

  console.log('✅ Created all subjects across branches');

  // ========== SAMPLE QUESTIONS (CS + GA) ==========
  const existingCount = await prisma.question.count({
    where: { explanation: { contains: 'seed_question' } },
  });

  if (existingCount === 0) {
    const questions = [
      // GA Questions
      { subjectId: ga.id, year: 2023, questionType: 'MCQ', marks: 1, negativeMarks: 0.33,
        questionText: 'Choose the most appropriate word to fill in the blank: "The committee _____ the proposal after thorough discussion."',
        optionA: 'accepted', optionB: 'excepted', optionC: 'expected', optionD: 'exempted',
        correctOption: 'A', explanation: 'seed_question: "Accepted" means to agree or approve, which fits the context.' },
      { subjectId: ga.id, year: 2023, questionType: 'NAT', marks: 1, negativeMarks: 0,
        questionText: 'If 3x + 7 = 22, what is the value of x?',
        numericalAnswer: 5, numericalRangeLow: 5, numericalRangeHigh: 5,
        explanation: 'seed_question: 3x = 22 - 7 = 15, so x = 5.' },

      // PDS (Programming and Data Structures) [Index 3]
      { subjectId: csSubjects[3].id, year: 2023, questionType: 'MCQ', marks: 1, negativeMarks: 0.33,
        questionText: 'What is the time complexity of searching in a balanced BST?',
        optionA: 'O(1)', optionB: 'O(log n)', optionC: 'O(n)', optionD: 'O(n log n)',
        correctOption: 'B', explanation: 'seed_question: Balanced BST height is O(log n), so search is O(log n).' },
      { subjectId: csSubjects[3].id, year: 2022, questionType: 'MSQ', marks: 2, negativeMarks: 0,
        questionText: 'Which data structure is used for implementing LRU cache?',
        optionA: 'Stack', optionB: 'Doubly Linked List',
        optionC: 'HashMap', optionD: 'Trie',
        correctOptions: 'B,C', explanation: 'seed_question: LRU cache uses doubly linked list + HashMap for O(1) operations.' },

      // Algorithms [Index 4]
      { subjectId: csSubjects[4].id, year: 2023, questionType: 'MCQ', marks: 2, negativeMarks: 0.67,
        questionText: 'Worst-case time complexity of QuickSort?',
        optionA: 'O(n log n)', optionB: 'O(n²)', optionC: 'O(n)', optionD: 'O(log n)',
        correctOption: 'B', explanation: 'seed_question: QuickSort degrades to O(n²) with bad pivot selection.' },

      // OS [Index 7]
      { subjectId: csSubjects[7].id, year: 2023, questionType: 'MCQ', marks: 1, negativeMarks: 0.33,
        questionText: 'Which scheduling algorithm may cause starvation?',
        optionA: 'Round Robin', optionB: 'FCFS', optionC: 'SJF', optionD: 'None',
        correctOption: 'C', explanation: 'seed_question: SJF can starve long processes.' },

      // DBMS [Index 8]
      { subjectId: csSubjects[8].id, year: 2023, questionType: 'MCQ', marks: 1, negativeMarks: 0.33,
        questionText: 'Which normal form removes transitive dependency?',
        optionA: '1NF', optionB: '2NF', optionC: '3NF', optionD: 'BCNF',
        correctOption: 'C', explanation: 'seed_question: 3NF eliminates transitive dependencies.' },

      // CN [Index 9]
      { subjectId: csSubjects[9].id, year: 2023, questionType: 'MCQ', marks: 1, negativeMarks: 0.33,
        questionText: 'Which OSI layer handles routing?',
        optionA: 'Data Link', optionB: 'Network', optionC: 'Transport', optionD: 'Session',
        correctOption: 'B', explanation: 'seed_question: Network Layer (Layer 3) handles routing.' },
    ];

    for (const q of questions) {
      await prisma.question.create({ data: q });
    }
    console.log(`✅ Created ${questions.length} sample questions`);
  } else {
    console.log(`⏭️  Skipping sample questions — ${existingCount} already exist`);
  }

  // ========== ADMIN USER ==========
  const adminHash = await bcrypt.hash('admin123', 12);
  await prisma.user.upsert({
    where: { email: 'admin@gateastra.com' },
    update: { role: 'ADMIN' },
    create: { name: 'Admin', email: 'admin@gateastra.com', password: adminHash, role: 'ADMIN' },
  });
  console.log('✅ Admin user ready  →  admin@gateastra.com / admin123');

  // ========== DEMO USER ==========
  const demoHash = await bcrypt.hash('password123', 12);
  await prisma.user.upsert({
    where: { email: 'demo@gateastra.com' },
    update: {},
    create: { name: 'Demo User', email: 'demo@gateastra.com', password: demoHash, role: 'USER' },
  });
  console.log('✅ Demo user ready   →  demo@gateastra.com / password123');
  console.log('🎉 Seeding complete!');
}

main()
  .catch((e) => { console.error(e); process.exit(1); })
  .finally(async () => { await prisma.$disconnect(); });
