const express = require('express');
const cors = require('cors');
require('dotenv').config();

const app = express();
const PORT = process.env.PORT || 5000;

app.use(cors());
app.use(express.json());

// Health check
app.get('/api/health', (req, res) => {
  res.json({ status: 'healthy', app: 'NEXORA API Gateway', timestamp: new Date() });
});

// Authentication placeholders
app.post('/api/auth/register', (req, res) => {
  const { name, phone, location, role } = req.body;
  res.status(201).json({ success: true, user: { id: 'artisan_101', name, phone, location, role } });
});

app.post('/api/auth/login', (req, res) => {
  const { phone } = req.body;
  res.json({ success: true, message: 'OTP sent to mobile', phone });
});

app.post('/api/auth/verify-otp', (req, res) => {
  const { phone, otp } = req.body;
  res.json({ success: true, token: 'mock-jwt-token-nexora', user: { id: 'artisan_101', phone } });
});

// AI Services Proxy to Python AI server
app.post('/api/ai/image-enhance', (req, res) => {
  const { imageUrl, brightness, contrast, aspectRatio } = req.body;
  res.json({
    success: true,
    processedImage: imageUrl,
    backgroundRemovedUrl: imageUrl,
    enhancedUrl: imageUrl,
    aspectRatio: aspectRatio || '1:1'
  });
});

app.post('/api/ai/copilot', (req, res) => {
  const { query, language } = req.body;
  res.json({
    success: true,
    query,
    detectedLanguage: language || 'mr',
    detectedIntent: 'PRICING',
    answer: 'AI Artisan Copilot Response for traditional craft management.',
    actions: [{ label: 'Check Pricing', route: '/pricing' }]
  });
});

app.listen(PORT, () => {
  console.log(`[NEXORA Backend] Running on http://localhost:${PORT}`);
});
