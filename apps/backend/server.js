
require('dotenv').config();

const express = require('express');
const cors = require('cors');

const app = express();

const PORT = process.env.PORT || 5000;

app.use(cors());
app.use(express.json());

// Backend health check
app.get('/api/health', (req, res) => {
  res.json({
    success: true,
    message: 'NEXIS backend is running',
    mode: process.env.AI_MODE || 'mock'
  });
});

// NEXIS AI Assistant endpoint
app.post('/api/chat', (req, res) => {
  const { message } = req.body;

  if (!message || !message.trim()) {
    return res.status(400).json({
      success: false,
      message: 'Please enter a message.'
    });
  }

  res.json({
    success: true,
    reply: `Hello! I am NEXIS. I received your message: ${message}. I am currently operating in development mode.`
  });
});

// NEXIS Backend Health Check
app.get('/health', (req, res) => {
  res.status(200).json({
    success: true,
    message: 'NEXIS backend is running',
    timestamp: new Date().toISOString()
  });
});

app.listen(PORT, () => {
  console.log(`NEXIS backend running on port ${PORT}`);
});
