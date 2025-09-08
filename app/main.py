from fastapi import FastAPI


app = FastAPI(title="FastAPI Hello")


@app.get("/hello")
def hello():
    return {"message": "Hola mundo desde FastAPI!"}