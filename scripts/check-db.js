const { PrismaClient } = require('@prisma/client');
const p = new PrismaClient();

async function main() {
  const users = await p.user.count();
  const questions = await p.question.count();
  const branches = await p.branch.count();
  const subjects = await p.subject.count();
  const tests = await p.test.count();
  const testAttempts = await p.testAttempt.count();
  const responses = await p.response.count();
  const feedbacks = await p.feedback.count();
  
  console.log('\n📊 Database Summary:');
  console.log(`   Users:        ${users}`);
  console.log(`   Branches:     ${branches}`);
  console.log(`   Subjects:     ${subjects}`);
  console.log(`   Questions:    ${questions}`);
  console.log(`   Tests:        ${tests}`);
  console.log(`   TestAttempts: ${testAttempts}`);
  console.log(`   Responses:    ${responses}`);
  console.log(`   Feedbacks:    ${feedbacks}`);
  
  // Show user list
  const userList = await p.user.findMany({ select: { id: true, name: true, email: true, role: true } });
  console.log('\n👤 Users:');
  userList.forEach(u => console.log(`   ${u.name} (${u.email}) - ${u.role}`));
}

main()
  .catch(e => console.error(e))
  .finally(() => p.$disconnect());
