from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

app = FastAPI(title="GEA Voice Studio API", version="0.1.0")

# Replace the development origins before deployment.
app.add_middleware(
    CORSMiddleware,
    allow_origins=["http://localhost:5173"],
    allow_credentials=True,
    allow_methods=["GET", "POST", "DELETE"],
    allow_headers=["*"],
)

@app.get("/health")
def health():
    return {"status": "ok", "service": "gea-voice-studio-api"}

@app.get("/v1/capabilities")
def capabilities():
    return {
        "text_to_speech": {"status": "planned"},
        "speech_to_text": {"status": "planned"},
        "voice_profiles": {"status": "consent_required"},
        "voice_conversion": {"status": "planned"},
    }
