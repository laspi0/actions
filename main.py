from fastapi import FastAPI
import uvicorn

app = FastAPI()

@app.get("/")
def read_root():
    return {"status": "Production", "service": "Mon API DevOps", "version": "1.0.0"}

@app.get("/health")
def health_check():
    return {"status": "Healthy"}

if __name__ == "__main__":
    uvicorn.run(app, host="0.0.0.0", port=8000)