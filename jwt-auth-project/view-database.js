const { Sequelize, DataTypes } = require('sequelize');
const sequelize = new Sequelize({
    dialect: 'sqlite',
    storage: './database.sqlite',
    logging: false
});

async function viewDatabase() {
    try {
        console.log('📊 DATABASE CONTENTS');
        console.log('====================\n');

        // Test connection
        await sequelize.authenticate();
        console.log('✅ Connected to database\n');

        // Get user count
        const userCount = await sequelize.model('User').count();
        console.log(`👥 Total Users: ${userCount}\n`);

        // Get all users
        const users = await sequelize.model('User').findAll({
            attributes: ['id', 'username', 'email', 'createdAt', 'updatedAt'],
            order: [['id', 'ASC']]
        });

        if (users.length === 0) {
            console.log('❌ No users found in database');
            return;
        }

        console.log('📋 USER LIST:');
        console.log('=============');

        users.forEach(user => {
            console.log(`ID: ${user.id}`);
            console.log(`Username: ${user.username}`);
            console.log(`Email: ${user.email}`);
            console.log(`Created: ${user.createdAt}`);
            console.log(`Updated: ${user.updatedAt}`);
            console.log('---');
        });

        // Database file info
        const fs = require('fs');
        if (fs.existsSync('./database.sqlite')) {
            const stats = fs.statSync('./database.sqlite');
            console.log(`💾 Database File: ${(stats.size / 1024).toFixed(2)} KB`);
        }

    } catch (error) {
        console.error('❌ Error:', error.message);
    } finally {
        await sequelize.close();
    }
}

viewDatabase();