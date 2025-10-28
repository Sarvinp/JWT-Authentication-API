const fetch = require('node-fetch');

const BASE_URL = 'http://localhost:3000';

async function testSQLiteAPI() {
    console.log('🧪 Testing JWT API with SQLite & Refresh Tokens...\n');

    // Test 1: Register a new user
    console.log('1. Testing registration...');
    try {
        const registerResponse = await fetch(`${BASE_URL}/register`, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
            },
            body: JSON.stringify({
                username: 'sqliteuser',
                password: 'sqlitepass123',
                email: 'sqlite@example.com'
            }),
        });
        const registerData = await registerResponse.json();
        console.log('Registration:', JSON.stringify(registerData, null, 2));
    } catch (error) {
        console.log('Registration failed:', error.message);
    }

    // Test 2: Login (get both tokens)
    console.log('\n2. Testing login...');
    try {
        const loginResponse = await fetch(`${BASE_URL}/login`, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
            },
            body: JSON.stringify({
                username: 'sqliteuser',
                password: 'sqlitepass123'
            }),
        });
        const loginData = await loginResponse.json();
        console.log('Login:', JSON.stringify(loginData, null, 2));

        if (loginData.accessToken && loginData.refreshToken) {
            const accessToken = loginData.accessToken;
            const refreshToken = loginData.refreshToken;

            // Test 3: Access protected route with access token
            console.log('\n3. Testing protected route...');
            const profileResponse = await fetch(`${BASE_URL}/profile`, {
                method: 'GET',
                headers: {
                    'Authorization': `Bearer ${accessToken}`,
                },
            });
            const profileData = await profileResponse.json();
            console.log('Profile:', JSON.stringify(profileData, null, 2));

            // Test 4: Refresh access token
            console.log('\n4. Testing token refresh...');
            const refreshResponse = await fetch(`${BASE_URL}/refresh-token`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                },
                body: JSON.stringify({
                    refreshToken: refreshToken
                }),
            });
            const refreshData = await refreshResponse.json();
            console.log('Token Refresh:', JSON.stringify(refreshData, null, 2));

            const newAccessToken = refreshData.accessToken;

            // Test 5: Use new access token
            console.log('\n5. Testing with new access token...');
            const profileResponse2 = await fetch(`${BASE_URL}/profile`, {
                method: 'GET',
                headers: {
                    'Authorization': `Bearer ${newAccessToken}`,
                },
            });
            const profileData2 = await profileResponse2.json();
            console.log('Profile with new token:', JSON.stringify(profileData2, null, 2));

            // Test 6: Logout
            console.log('\n6. Testing logout...');
            const logoutResponse = await fetch(`${BASE_URL}/logout`, {
                method: 'POST',
                headers: {
                    'Authorization': `Bearer ${newAccessToken}`,
                },
            });
            const logoutData = await logoutResponse.json();
            console.log('Logout:', JSON.stringify(logoutData, null, 2));

            console.log('\n🎉 All SQLite tests completed successfully!');
        }
    } catch (error) {
        console.log('Test failed:', error.message);
    }
}

testSQLiteAPI();