from fastapi import FastAPI, WebSocket, WebSocketDisconnect

app = FastAPI(title="LUMORA AI Companion")


def lumi_response(message: str):
    message = message.lower()

    if "hello" in message or "hi" in message:
        return "Hello! I'm Lumi. How are you feeling today?"
    elif "sad" in message:
        return "It's okay to feel low. I'm here to listen."
    elif "stress" in message:
        return "Take a deep breath. Let's take things slowly."
    elif "happy" in message:
        return "That's great! What made you happy today?"
    else:
        return "I'm listening. Tell me more."


@app.websocket("/ws/lumi")
async def chat_with_lumi(websocket: WebSocket):
    await websocket.accept()

    try:
        while True:
            message = await websocket.receive_text()
            response = lumi_response(message)
            await websocket.send_text(response)

    except WebSocketDisconnect:
        print("Lumi connection closed.")


@app.get("/")
def home():
    return {"project": "LUMORA", "status": "Running"}
