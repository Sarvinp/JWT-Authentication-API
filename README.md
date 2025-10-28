# JWT Authentication API 🔐

A simple, secure, and production-ready JWT authentication API built with Node.js, Express, and SQLite. Features user registration, login, refresh tokens, protected routes, and a built-in database viewer.

## 🚀 Features

- **User Registration & Login** - Secure user authentication
- **JWT Tokens** - Access tokens (15min) + Refresh tokens (7 days)
- **Protected Routes** - Middleware for route protection
- **Password Hashing** - BCrypt for secure password storage
- **SQLite Database** - No setup required, auto-creates database
- **Database Viewer** - Built-in API endpoints to view data
- **Refresh Token Rotation** - Secure token refresh mechanism
- **Error Handling** - Comprehensive error responses
- **CORS Ready** - Ready for frontend integration

## 📦 Quick Start

### Prerequisites
- Node.js (v14 or higher)
- npm

### Installation

**Clone the repository**

```bash
git clone https://github.com/sarvinp/jwt-auth-api.git
cd jwt-auth-api
##Install dependencies
npm install
##Start the server
npm start
##Test the API
npm test
##The API will be running at http://localhost:3000
```
## 🛠️ API Endpoints

**🔐 Authentication**
Method	Endpoint	Description	Body
POST	/register	Register new user	{username, password, email}
POST	/login	Login user	{username, password}
POST	/refresh-token	Refresh access token	{refreshToken}
POST	/logout	Logout user	Authorization: Bearer <token>

**🛡️ Protected Routes**
Method	Endpoint	Description	Headers
GET	/profile	Get user profile	Authorization: Bearer <token>
GET	/dashboard	Access dashboard	Authorization: Bearer <token>

**🗃️ Database Management (Development)**
Method	Endpoint	Description
GET	/db/info	Database information
GET	/db/users	View all users
GET	/db/stats	Database statistics
GET	/db/users/:id	Get specific user
DELETE	/db/users/:id	Delete user (testing)

**🌐 Public Routes**
Method	Endpoint	Description
GET	/	API information & documentation
GET	/users	Get all users (public view)

**Authentication**
## 🔧 Usage Examples
**Register a User**
```bash
curl -X POST http://localhost:3000/register \
  -H "Content-Type: application/json" \
  -d '{"username":"john","password":"password123","email":"john@example.com"}'
```
**Login**
```bash
curl -X POST http://localhost:3000/login \
  -H "Content-Type: application/json" \
  -d '{"username":"john","password":"password123"}'
```
**Access Protected Route**
```bash
curl -X GET http://localhost:3000/profile \
  -H "Authorization: Bearer <your-token>"
## 🗃️ Project Structure
```text
jwt-auth-api/
├── app.js                 # Main application file
├── package.json           # Dependencies and scripts
├── database.sqlite        # SQLite database (auto-created)
├── test/                  # Test scripts
│   ├── test-api.js        # Main test script
│   └── populate-data.js   # Database population script
└── *.ps1                  # PowerShell scripts for Windows
```
## 📝 Scripts
```bash
npm Scripts
npm start - Start the server

npm run dev - Start with nodemon (auto-restart)

npm test - Run API tests

npm run populate - Populate with test data

PowerShell Scripts (Windows)
.\test-api.ps1 - Comprehensive API testing

.\view-db.ps1 - View database contents

.\reset-db.ps1 - Reset database

.\cleanup-db.ps1 - Cleanup test users
```
## 🛡️ Security Features
```text
JWT Tokens - Stateless authentication

Password Hashing - BCrypt with salt rounds

Token Expiration - Short-lived access tokens

Refresh Tokens - Secure token rotation

Input Validation - Request data validation

Error Handling - No sensitive data leakage
```

## 🔄 Token Flow
Login → Get accessToken (15min) + refreshToken (7 days)

API Calls → Use accessToken in Authorization header

Token Expires → Use /refresh-token endpoint with refreshToken

Logout → Invalidate refreshToken on server


## 🗄️ Database Schema
```sql
Users Table:
- id (Primary Key, Auto Increment)
- username (Unique)
- email (Unique)
- password (Hashed)
- refreshToken
- createdAt
- updatedAt
```

## 🌐 Frontend Integration
**Example Frontend Usage**
```javascript
// Login
const login = async (username, password) => {
  const response = await fetch('http://localhost:3000/login', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ username, password })
  });
  const data = await response.json();
  localStorage.setItem('token', data.accessToken);
  localStorage.setItem('refreshToken', data.refreshToken);
  return data;
};

// Protected API Call
const getProfile = async () => {
  const token = localStorage.getItem('token');
  const response = await fetch('http://localhost:3000/profile', {
    headers: { 'Authorization': `Bearer ${token}` }
  });
  return await response.json();
};
```
## 🚨 Error Handling
The API returns consistent error responses:

```json
{
  "success": false,
  "message": "Error description"
}
```
**Common HTTP Status Codes**
200 - Success

400 - Bad Request (validation errors)

401 - Unauthorized (missing/invalid token)

403 - Forbidden (invalid/expired token)

404 - Not Found

409 - Conflict (user already exists)

500 - Internal Server Error

## 🔧 Configuration
Environment Variables
Create a .env file for production:

env
JWT_SECRET=your-super-secret-key
JWT_REFRESH_SECRET=your-refresh-secret-key
PORT=3000
Customization
Modify token expiration in app.js

Add user roles and permissions

Integrate with other databases (PostgreSQL, MongoDB)

Add email verification

Implement rate limiting

## 🧪 Testing
Automated Tests
```bash
npm test
Manual Testing
Start server: npm start

Use provided PowerShell scripts

Test endpoints with Postman/curl

View database at: http://localhost:3000/db/users
```
## 📈 Monitoring
Check API health and statistics:

http://localhost:3000/db/info - Database information

http://localhost:3000/db/stats - Usage statistics

## 🚀 Deployment
For Production
Set environment variables

Use process manager (PM2)

Enable HTTPS

Set up proper CORS for your domain

Use a production database

PM2 Example
```bash
npm install -g pm2
pm2 start app.js --name "jwt-auth-api"
```
## 🤝 Contributing
```text
Fork the repository

Create a feature branch

Make your changes

Add tests

Submit a pull request
```
## 🙏 Acknowledgments
Built with Express.js

JWT implementation with jsonwebtoken

Database with Sequelize & SQLite

Password hashing with bcryptjs

## ⭐ Star this repo if you found it helpful!


## Additional Files You Might Want:

`.gitignore`
`node_modules/`
`database.sqlite`
`.env`
`*.log`
`.DS_Store`
`Thumbs.db`
