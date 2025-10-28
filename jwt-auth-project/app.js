const express = require('express');
const jwt = require('jsonwebtoken');
const bcrypt = require('bcryptjs');
const { Sequelize, DataTypes } = require('sequelize');

const app = express();
app.use(express.json());

// Simple SQLite setup
const sequelize = new Sequelize({
    dialect: 'sqlite',
    storage: './database.sqlite',
    logging: true // This will show SQL queries and errors
});

// Simple User model
const User = sequelize.define('User', {
    username: { type: DataTypes.STRING, unique: true },
    email: { type: DataTypes.STRING, unique: true },
    password: DataTypes.STRING,
    refreshToken: DataTypes.STRING
});

// Initialize database
sequelize.sync().then(() => {
    console.log('Database synchronized');
});

const JWT_SECRET = 'test-secret';

// Simple register endpoint
app.post('/register', async (req, res) => {
    try {
        console.log('Registration attempt:', req.body);

        const { username, password, email } = req.body;

        if (!username || !password || !email) {
            return res.status(400).json({ error: 'Missing fields' });
        }

        // Check if user exists
        const existing = await User.findOne({ where: { username } });
        if (existing) {
            return res.status(400).json({ error: 'User exists' });
        }

        // Hash password
        const hashedPassword = await bcrypt.hash(password, 10);

        // Create user
        const user = await User.create({
            username,
            email,
            password: hashedPassword
        });

        res.json({
            success: true,
            user: { id: user.id, username: user.username, email: user.email }
        });

    } catch (error) {
        console.error('Registration error:', error);
        res.status(500).json({ error: 'Server error: ' + error.message });
    }
});

// Simple login endpoint
app.post('/login', async (req, res) => {
    try {
        const { username, password } = req.body;

        const user = await User.findOne({ where: { username } });
        if (!user) {
            return res.status(401).json({ error: 'Invalid credentials' });
        }

        const validPassword = await bcrypt.compare(password, user.password);
        if (!validPassword) {
            return res.status(401).json({ error: 'Invalid credentials' });
        }

        const token = jwt.sign({ userId: user.id }, JWT_SECRET, { expiresIn: '1h' });

        res.json({
            success: true,
            token,
            user: { id: user.id, username: user.username, email: user.email }
        });

    } catch (error) {
        console.error('Login error:', error);
        res.status(500).json({ error: 'Server error' });
    }
});

// Test route
app.get('/', (req, res) => {
    res.json({ message: 'Server is working' });
});

app.listen(3000, () => {
    console.log('Server started on port 3000');
});