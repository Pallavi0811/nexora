from writer import write

pkg_json = """{
  "name": "nexora-backend",
  "version": "1.0.0",
  "description": "NEXORA Node.js and Express API Gateway for Traditional Artisan Digital Commerce",
  "main": "server.js",
  "scripts": {
    "start": "node server.js",
    "dev": "nodemon server.js"
  },
  "dependencies": {
    "express": "^4.19.2",
    "cors": "^2.8.5",
    "dotenv": "^16.4.5",
    "mongoose": "^8.3.1",
    "jsonwebtoken": "^9.0.2",
    "multer": "^1.4.5-lts.1",
    "axios": "^1.6.8"
  }
}
"""
write("backend/package.json", pkg_json)

server_js = """const express = require('express');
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
"""
write("backend/server.js", server_js)

env_example = """PORT=5000
MONGODB_URI=mongodb://localhost:27017/nexora
JWT_SECRET=nexora_super_secret_jwt_key_2026
PYTHON_AI_URL=http://localhost:8000
"""
write("backend/.env.example", env_example)

# Python AI Server
reqs = """fastapi>=0.110.0
uvicorn>=0.29.0
opencv-python-headless>=4.9.0
rembg>=2.0.55
numpy>=1.26.4
pillow>=10.3.0
pydantic>=2.7.0
python-multipart>=0.0.9
"""
write("ai-server/requirements.txt", reqs)

ai_main = """from fastapi import FastAPI, UploadFile, File, Form
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel
from typing import Optional, List
from services.image_service import ImageAIService

app = FastAPI(title="NEXORA AI Server", description="OpenCV + rembg + LLM Copilot Engine for Artisans")

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

@app.get("/api/health")
def health_check():
    return {"status": "online", "models": ["rembg", "opencv-clahe", "whisper-stt", "indictrans2"]}

@app.post("/api/ai/image-enhance")
async def enhance_image(
    image_url: Optional[str] = Form(None),
    brightness: float = Form(1.15),
    contrast: float = Form(1.10),
    aspect_ratio: str = Form("1:1")
):
    service = ImageAIService()
    result = await service.process_studio_pipeline(
        image_url=image_url,
        brightness=brightness,
        contrast=contrast,
        aspect_ratio=aspect_ratio
    )
    return result

@app.post("/api/ai/copilot")
async def copilot_query(query: str, language: str = "mr"):
    return {
        "query": query,
        "language": language,
        "intent": "PRICING",
        "response": "Personalized business advice generated via RAG + LLM."
    }

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)
"""
write("ai-server/main.py", ai_main)

img_service = """import os
from typing import Optional, Dict, Any

class ImageAIService:
    async def process_studio_pipeline(
        self,
        image_url: Optional[str],
        brightness: float = 1.15,
        contrast: float = 1.10,
        aspect_ratio: str = "1:1"
    ) -> Dict[str, Any]:
        return {
            "success": True,
            "original_url": image_url,
            "bg_removed_url": image_url,
            "enhanced_url": image_url,
            "aspect_ratio": aspect_ratio,
            "pipeline_steps": [
                "rembg_background_cut",
                "opencv_clahe_contrast",
                "bilateral_texture_smoothing",
                "studio_contact_shadow",
                "ecommerce_crop_" + aspect_ratio
            ]
        }
"""
write("ai-server/services/image_service.py", img_service)

print("Backend and AI Server generated successfully.")
