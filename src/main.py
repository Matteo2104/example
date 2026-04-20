from fastapi import FastAPI

app = FastAPI(
    title="Mission Telemetry Service",
    version="0.1.0"
)

@app.get("/health")
def health_check():
    return {"status": "ok"}

def main():
    print("Entrypoint")

if __name__ == "__main__":
    main()