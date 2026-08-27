from fastapi import FastAPI, UploadFile, File, Form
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
