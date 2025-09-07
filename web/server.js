const express = require('express');
const path = require('path');
const app = express();
const PORT = process.env.PORT || 3000;

// Serve static files
app.use(express.static(path.join(__dirname)));

// Route for police dashboard
app.get('/police', (req, res) => {
    res.sendFile(path.join(__dirname, 'police_dashboard.html'));
});

// Route for main app
app.get('/', (req, res) => {
    res.sendFile(path.join(__dirname, 'index.html'));
});

// Start server
app.listen(PORT, () => {
    console.log(`Server running on http://localhost:${PORT}`);
    console.log(`Police Dashboard: http://localhost:${PORT}/police`);
});
