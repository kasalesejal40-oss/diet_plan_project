import pandas as pd
from sklearn.model_selection import train_test_split
from sklearn.preprocessing import LabelEncoder
from sklearn.multioutput import MultiOutputClassifier
from sklearn.ensemble import RandomForestClassifier
import joblib

# 1️⃣ Load dataset
df = pd.read_csv("smart_diet_food_dataset_1500.csv")

# 2️⃣ Encode categorical columns
label_encoders = {}

categorical_cols = ["gender", "goal", "breakfast", "lunch", "dinner"]

for col in categorical_cols:
    le = LabelEncoder()
    df[col] = le.fit_transform(df[col])
    label_encoders[col] = le

# 3️⃣ Define features & targets
X = df[
    ["age", "gender", "height", "weight", "bmi",
     "diabetes", "high_bp", "heart_disease"]
]

y = df[["goal", "breakfast", "lunch", "dinner"]]

# 4️⃣ Train-test split
X_train, X_test, y_train, y_test = train_test_split(
    X, y, test_size=0.2, random_state=42
)

# 5️⃣ Train model
model = MultiOutputClassifier(
    RandomForestClassifier(
        n_estimators=200,
        random_state=42
    )
)

model.fit(X_train, y_train)

# 6️⃣ Save model & encoders
joblib.dump(model, "smart_diet_model.pkl")
joblib.dump(label_encoders, "label_encoders.pkl")

print("✅ Model trained & saved successfully")
    
