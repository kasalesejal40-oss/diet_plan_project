from flask import Flask, request, jsonify
import google.generativeai as genai
from flask_cors import CORS

app = Flask(__name__)
CORS(app)

genai.configure(api_key="AIzaSyAIxgk-yEWNdA6Nl0rRK8w99Ui0HgHk2t8")

model = genai.GenerativeModel("gemini-2.5-flash")

SYSTEM_PROMPT = """
You are a diet and health assistant.
Only answer questions related to diet, nutrition, calories, BMI, fitness, and healthy lifestyle.
If the question is unrelated, reply:
"I can only help with diet and health questions."
"""

@app.route("/chat", methods=["POST"])
def chat():
    data = request.json
    history = data.get("history", [])

    contents = [SYSTEM_PROMPT]
    for msg in history:
        contents.append(f"{msg['role']}: {msg['text']}")

    try:
        response = model.generate_content(contents)
        return jsonify({"reply": response.text})
    except Exception as e:
        return jsonify({"reply": "Something went wrong. Please try again."}), 500


if __name__ == "__main__":
    app.run(debug=True)
