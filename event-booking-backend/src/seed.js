import { PrismaClient } from '@prisma/client';

const prisma = new PrismaClient();

async function main() {
  console.log('🌱 Seeding database...');

  // Clear existing data
  await prisma.booking.deleteMany();
  await prisma.event.deleteMany();

  // Create sample events
  const events = await prisma.event.createMany({
    data: [
      {
        title: 'Tech Conference 2025',
        dateTime: new Date('2025-03-15T09:00:00Z'),
        capacity: 100,
        availableSeats: 100
      },
      {
        title: 'Music Festival',
        dateTime: new Date('2025-04-20T14:00:00Z'),
        capacity: 500,
        availableSeats: 500
      },
      {
        title: 'Startup Meetup',
        dateTime: new Date('2025-02-10T18:00:00Z'),
        capacity: 50,
        availableSeats: 50
      },
      {
        title: 'Web Development Workshop',
        dateTime: new Date('2025-03-01T10:00:00Z'),
        capacity: 30,
        availableSeats: 30
      },
      {
        title: 'AI & Machine Learning Summit',
        dateTime: new Date('2025-05-05T08:00:00Z'),
        capacity: 200,
        availableSeats: 200
      }
    ]
  });

  console.log(`✅ Created ${events.count} events`);
  console.log('✨ Seeding completed!');
}

main()
  .catch((e) => {
    console.error('❌ Seeding failed:', e);
    process.exit(1);
  })
  .finally(async () => {
    await prisma.$disconnect();
  });
