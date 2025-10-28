const fetch = require('node-fetch');

const BASE_URL = 'http://localhost:3000';

const testUsers = [
    { username: 'alice', password: 'alice123', email: 'alice@example.com' },
    { username: 'bob', password: 'bob123', email: 'bob@example.com' },
    { username: 'charlie', password: 'charlie123', email: 'charlie@example.com' },
    { username: 'diana', password: 'diana123', email: 'diana@example.com' },
    { username: 'eve', password: 'eve123', email: 'eve@example.com' },
    { username: 'frank', password: 'frank123', email: 'frank@example.com' },
    { username: 'grace', password: 'grace123', email: 'grace@example.com' },
    { username: 'henry', password: 'henry123', email: 'henry@example.com' },
    { username: 'ivy', password: 'ivy123', email: 'ivy@example.com' },
    { username: 'jack', password: 'jack123', email: 'jack@example.com' }
];

async function populateDatabase() {
    console.log('📝 Populating database with test users...\n');
    console.log('=========================================\n');

    let createdCount = 0;
    let skippedCount = 0;
    let errorCount = 0;

    for (const user of testUsers) {
        try {
            const response = await fetch(`${BASE_URL}/register`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                },
                body: JSON.stringify(user),
            });

            const data = await response.json();

            if (data.success) {
                console.log(`✅ Created user: ${user.username} (ID: ${data.user.id})`);
                createdCount++;
            } else {
                console.log(`⚠️  User ${user.username} already exists: ${data.message}`);
                skippedCount++;
            }
        } catch (error) {
            console.log(`❌ Error creating user ${user.username}:`, error.message);
            errorCount++;
        }

        // Small delay to avoid overwhelming the server
        await new Promise(resolve => setTimeout(resolve, 100));
    }

    console.log('\n=========================================');
    console.log('🎉 Database population completed!');
    console.log(`📊 Summary:`);
    console.log(`   ✅ Created: ${createdCount} users`);
    console.log(`   ⚠️  Skipped: ${skippedCount} users (already exist)`);
    console.log(`   ❌ Errors: ${errorCount} users`);

    console.log('\n🔗 Useful links:');
    console.log('   📋 All users: http://localhost:3000/db/users');
    console.log('   📊 Database info: http://localhost:3000/db/info');
    console.log('   📈 Statistics: http://localhost:3000/db/stats');

    // Show database stats after population
    try {
        console.log('\n📈 Fetching final database statistics...');
        const statsResponse = await fetch(`${BASE_URL}/db/stats`);
        const statsData = await statsResponse.json();

        if (statsData.success) {
            console.log(`   Total users in database: ${statsData.statistics.totalUsers}`);
            console.log(`   Database file size: ${statsData.statistics.databaseFile.size}`);
        }
    } catch (error) {
        console.log('   Could not fetch final statistics');
    }
}

// Handle command line arguments
const args = process.argv.slice(2);
if (args.includes('--help') || args.includes('-h')) {
    console.log(`
Usage: node test/populate-data.js [options]

Options:
  --help, -h     Show this help message
  --clear, -c    Clear database before populating (WARNING: deletes all data)

Examples:
  node test/populate-data.js          # Add test users
  node test/populate-data.js --clear  # Clear database and add test users
  `);
    process.exit(0);
}

// Run the population
populateDatabase();