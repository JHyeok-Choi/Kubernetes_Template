from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

from app.core.config import get_settings
from app.routers import health, users

settings = get_settings()

app = FastAPI(
    title=settings.app_name,
    version="0.2.0",
)


# React frontend에서 FastAPI를 호출할 수 있도록 CORS를 설정합니다.
allowed_origins = [
    origin.strip()
    for origin in settings.cors_origins.split(",")
    if origin.strip()
]

app.add_middleware(
    CORSMiddleware,
    allow_origins=allowed_origins,
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


@app.get("/")
def root():
    return {
        "message": "FastAPI backend is running on K3s",
        "docs": "/docs",
        "health": "/health",
        "users": "/api/users",
    }


@app.get("/api/hello")
def hello():
    return {
        "message": "Hello from FastAPI",
        "service": "backend",
        "environment": settings.app_env,
    }


app.include_router(health.router)
app.include_router(users.router)
