# Police Dashboard - Travel Safe App

## Overview
The Police Dashboard is a separate web application designed exclusively for police officers to monitor tourist safety in real-time. It provides a secure interface to view active tourists, manage alerts, and respond to emergency situations.

## Features
- **Real-time Monitoring**: Live updates of tourist locations and status
- **Alert Management**: View and resolve panic alerts and emergency situations
- **Statistics Dashboard**: Overview of active tourists, alerts, and coverage area
- **Secure Access**: Police-only authentication system
- **Responsive Design**: Works on desktop and mobile devices

## Setup Instructions

### Prerequisites
- Node.js (version 14 or higher)
- Firebase project with Firestore enabled

### Installation

1. **Navigate to the web directory:**
   ```bash
   cd web
   ```

2. **Install dependencies:**
   ```bash
   npm install
   ```

3. **Start the server:**
   ```bash
   npm start
   ```

4. **Access the dashboard:**
   - Open your browser and go to: `http://localhost:3000/police`
   - Use the following credentials to login:
     - **Police ID:** `police001`
     - **Password:** `police123`

### Development Mode
For development with auto-restart:
```bash
npm run dev
```

## Security Features

### Authentication
- Police officers must authenticate with valid credentials
- Session management prevents unauthorized access
- Logout functionality clears all session data

### Data Access
- Only authorized police personnel can access the dashboard
- Real-time data is fetched securely from Firebase
- No tourist personal data is stored locally

## Dashboard Sections

### 1. Statistics Overview
- **Active Tourists**: Number of currently tracked tourists
- **Active Alerts**: Unresolved emergency alerts
- **Resolved Today**: Number of alerts resolved today
- **Coverage Area**: Percentage of area under surveillance

### 2. Active Alerts
- Real-time list of panic button activations
- Alert details including location and timestamp
- One-click alert resolution
- Critical alerts highlighted in red

### 3. Tourist Monitoring
- List of all active tourists
- Real-time location updates
- Tourist contact information
- Online/offline status indicators

## Technical Details

### Firebase Integration
- Uses Firebase Firestore for real-time data
- Listens to `tourists` and `alerts` collections
- Automatic updates when data changes
- Secure connection with proper authentication

### Real-time Updates
- WebSocket-like functionality through Firebase listeners
- No page refresh required for updates
- Instant notification of new alerts
- Live location tracking

## Deployment

### Production Deployment
1. **Deploy to a web server** (Heroku, Vercel, Netlify, etc.)
2. **Update Firebase configuration** if needed
3. **Set up proper domain** for police access
4. **Configure SSL certificate** for secure access
5. **Set up monitoring** and logging

### Environment Variables
Create a `.env` file with:
```
PORT=3000
FIREBASE_PROJECT_ID=your-project-id
FIREBASE_API_KEY=your-api-key
```

## Security Considerations

### Access Control
- Dashboard is only accessible to authorized police personnel
- No public access to sensitive data
- Regular credential rotation recommended

### Data Privacy
- Tourist data is only displayed to authorized officers
- No data is stored on the client side
- All communications are encrypted

### Monitoring
- Log all access attempts
- Monitor for suspicious activity
- Regular security audits recommended

## Troubleshooting

### Common Issues

1. **Firebase Connection Error**
   - Check Firebase configuration
   - Verify Firestore rules allow read access
   - Ensure internet connection

2. **Real-time Updates Not Working**
   - Check Firebase listener setup
   - Verify collection names match
   - Check browser console for errors

3. **Authentication Issues**
   - Verify police credentials
   - Check session management
   - Clear browser cache if needed

### Support
For technical support or issues, contact the development team.

## License
This police dashboard is part of the Travel Safe application and is intended for authorized police use only.
