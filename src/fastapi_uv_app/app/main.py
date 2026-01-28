from fastapi import FastAPI

app = FastAPI()

@app.get("/")
def read_root(name: str = "Guest"):
    return {"message": f"Hello test, {name} ! Welcome to FastAPI!"}

