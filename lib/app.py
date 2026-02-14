from flask import Flask, request, jsonify
from flask_cors import CORS   # ✅ ADD
import joblib
import pandas as pd

app = Flask(__name__)
CORS(app)  # ✅ ADD (THIS FIXES THE ERROR)

# Load model and encoders
model = joblib.load("model/diet_model.pkl")
le_disease = joblib.load("model/le_disease.pkl")
le_pref = joblib.load("model/le_pref.pkl")
le_goal = joblib.load("model/le_goal.pkl")
le_meal = joblib.load("model/le_meal.pkl")

ALLOWED_DISEASES = list(le_disease.classes_)
ALLOWED_PREFS = list(le_pref.classes_)
ALLOWED_GOALS = list(le_goal.classes_)

@app.route("/")
def home():
    return "AI Diet Planner API Running"

@app.route("/predict", methods=["POST"])
def predict():
    try:
        data = request.get_json()

        bmi = float(data["bmi"])
        disease = data["disease"]
        preference = data["preference"]
        goal = data["goal"]

        if disease not in ALLOWED_DISEASES:
            disease = ALLOWED_DISEASES[0]
        if preference not in ALLOWED_PREFS:
            preference = ALLOWED_PREFS[0]
        if goal not in ALLOWED_GOALS:
            goal = ALLOWED_GOALS[0]

        input_df = pd.DataFrame([[
            bmi,
            le_disease.transform([disease])[0],
            le_pref.transform([preference])[0],
            le_goal.transform([goal])[0]
        ]], columns=["bmi", "disease", "preference", "goal"])

        prediction = model.predict(input_df)
        meal = le_meal.inverse_transform(prediction)[0]

        breakfast, lunch, dinner = meal.split("|")

        return jsonify({
            "breakfast": breakfast,
            "lunch": lunch,
            "dinner": dinner
        })

    except Exception as e:
        return jsonify({
            "error": str(e),
            "breakfast": "Default Breakfast",
            "lunch": "Default Lunch",
            "dinner": "Default Dinner"
        }), 500

if __name__ == "__main__":
    app.run(debug=True)
