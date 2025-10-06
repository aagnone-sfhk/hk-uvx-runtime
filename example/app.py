"""
Example FastAPI app that runs via uvx
"""
from fastapi import FastAPI

app = FastAPI()


@app.get("/")
def read_root():
    return {
        "message": "Hello from uvx!",
        "info": "This app is running via uvx without any requirements.txt"
    }


@app.get("/health")
def health():
    return {"status": "healthy"}

