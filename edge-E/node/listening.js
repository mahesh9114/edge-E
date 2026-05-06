const { exec } = require('child_process');
const express = require('express');
const app = express();

// --- START ENDPOINT ---
app.get('/start', (req, res) => {
    console.log("🚀 Starting tunnel...");
    exec('bash ~/edge-b/scripts/connect.sh');
    res.send({ status: "running" });
});

// --- STOP ENDPOINT ---
app.get('/stop', (req, res) => {
    console.log("🛑 Stopping tunnel...");
    exec('bash ~/edge-b/scripts/stop.sh');
    res.send({ status: "stopped" });
});

app.listen(3000, '0.0.0.0', () => {
    console.log("📡 Edge-B Remote Control active on Port 3000");
});
