const { PrismaClient } = require('@prisma/client');
const bcrypt = require('bcryptjs');

const prisma = new PrismaClient();

async function addAdmin() {
  const email = 'admin@gateastra.com';
  const password = 'admin123';
  const hashedPassword = await bcrypt.hash(password, 12);

  const adminUser = await prisma.user.upsert({
    where: { email },
    update: { role: 'ADMIN' },
    create: {
      name: 'Admin User',
      email: email,
      password: hashedPassword,
      role: 'ADMIN',
    },
  });

  console.log('✅ Admin user successfully created or updated!');
  console.log(`Email: ${email}`);
  console.log(`Password: ${password}`);
}

addAdmin()
  .catch(console.error)
  .finally(() => prisma.$disconnect());
