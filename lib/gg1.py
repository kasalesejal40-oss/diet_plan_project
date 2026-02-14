# ==========================================
# Logistic Regression Dish Recommender
# Extended for Multiple Diet Types
# ==========================================

import random
import numpy as np
import pandas as pd
import joblib
from sklearn.model_selection import train_test_split
from sklearn.linear_model import LogisticRegression
from sklearn.pipeline import Pipeline
from sklearn.compose import ColumnTransformer
from sklearn.preprocessing import OneHotEncoder

# --------------------------------
# 1. Dish Mapping (Extended)
# --------------------------------

dish_map = {
    ("low_protein", "breakfast"): ["fruit_bowl", "oatmeal", "toast_jam", "pancakes", "smoothie", "cornflakes", "banana_bread", "avocado_toast", "chia_pudding", "granola"],
    ("low_protein", "lunch"): ["veg_soup", "garden_salad", "pasta_olive_oil", "rice_vegetables", "tomato_soup", "cucumber_sandwich", "veg_wrap", "quinoa_salad", "roasted_veggies", "pumpkin_soup"],
    ("low_protein", "dinner"): ["veg_stirfry", "mushroom_risotto", "vegetable_curry", "grilled_vegetables", "zucchini_pasta", "veg_noodles", "stuffed_peppers", "spinach_rice", "veg_tacos", "lentil_soup"],

    ("high_protein", "breakfast"): ["egg_omelette", "protein_shake", "greek_yogurt", "scrambled_eggs", "cottage_cheese", "peanut_butter_toast", "protein_pancakes", "turkey_sandwich", "boiled_eggs", "tofu_scramble"],
    ("high_protein", "lunch"): ["grilled_chicken", "beef_steak", "salmon_salad", "chicken_wrap", "turkey_bowl", "tuna_salad", "egg_salad", "tofu_bowl", "shrimp_rice", "chicken_quinoa"],
    ("high_protein", "dinner"): ["grilled_salmon", "steak_veggies", "chicken_stirfry", "baked_fish", "tofu_curry", "turkey_meatballs", "lentil_curry", "prawn_stirfry", "beef_bowl", "chicken_soup"],

    ("low_carb_veg", "breakfast"): ["avocado_smoothie", "spinach_omelette", "almond_porridge", "veggie_scramble", "chia_seed_pudding"],
    ("low_carb_veg", "lunch"): ["zucchini_noodles", "cauliflower_rice_bowl", "stuffed_peppers", "broccoli_salad", "veggie_stirfry"],
    ("low_carb_veg", "dinner"): ["baked_tofu", "eggplant_curry", "grilled_veggies", "kale_salad", "mushroom_stirfry"],

    ("low_carb_nonveg", "breakfast"): ["egg_bacon_scramble", "smoked_salmon", "chicken_sausage", "omelette", "protein_shake"],
    ("low_carb_nonveg", "lunch"): ["grilled_chicken_salad", "beef_stirfry", "prawn_salad", "turkey_lettuce_wrap", "tuna_bowl"],
    ("low_carb_nonveg", "dinner"): ["baked_salmon", "chicken_curry", "beef_steak_veggies", "prawn_stirfry", "turkey_meatballs"],

    ("high_protein_veg", "breakfast"): ["greek_yogurt", "protein_pancakes", "cottage_cheese", "tofu_scramble", "protein_smoothie"],
    ("high_protein_veg", "lunch"): ["tofu_bowl", "lentil_salad", "chickpea_curry", "quinoa_salad", "tempeh_stirfry"],
    ("high_protein_veg", "dinner"): ["lentil_curry", "tofu_curry", "chickpea_stew", "tempeh_stirfry", "vegetable_protein_bowl"],

    ("high_protein_nonveg", "breakfast"): ["egg_omelette", "turkey_sausage", "protein_shake", "scrambled_eggs", "chicken_wrap"],
    ("high_protein_nonveg", "lunch"): ["grilled_chicken", "beef_steak", "salmon_salad", "tuna_bowl", "shrimp_stirfry"],
    ("high_protein_nonveg", "dinner"): ["grilled_salmon", "chicken_stirfry", "beef_bowl", "baked_fish", "prawn_curry"],

    ("balanced_veg", "breakfast"): ["fruit_bowl", "oatmeal", "smoothie", "granola", "avocado_toast"],
    ("balanced_veg", "lunch"): ["pasta_vegetables", "quinoa_salad", "veggie_wrap", "garden_salad", "lentil_soup"],
    ("balanced_veg", "dinner"): ["vegetable_curry", "stuffed_peppers", "mushroom_risotto", "veg_stirfry", "spinach_rice"],

    ("balanced_nonveg", "breakfast"): ["scrambled_eggs", "protein_shake", "toast_jam", "greek_yogurt", "cottage_cheese"],
    ("balanced_nonveg", "lunch"): ["grilled_chicken", "salmon_salad", "turkey_bowl", "egg_salad", "tofu_bowl"],
    ("balanced_nonveg", "dinner"): ["grilled_salmon", "chicken_stirfry", "baked_fish", "beef_bowl", "lentil_curry"],

    ("pcos_friendly", "breakfast"): ["oatmeal", "greek_yogurt", "chia_pudding", "smoothie", "almond_porridge"],
    ("pcos_friendly", "lunch"): ["quinoa_salad", "lentil_soup", "veg_wrap", "tofu_bowl", "chickpea_curry"],
    ("pcos_friendly", "dinner"): ["grilled_veggies", "tofu_curry", "veg_stirfry", "mushroom_risotto", "stuffed_peppers"],

    ("heart_healthy", "breakfast"): ["oatmeal", "fruit_bowl", "avocado_toast", "smoothie", "chia_pudding"],
    ("heart_healthy", "lunch"): ["garden_salad", "quinoa_salad", "veg_wrap", "grilled_vegetables", "lentil_soup"],
    ("heart_healthy", "dinner"): ["grilled_salmon", "vegetable_curry", "tofu_curry", "spinach_rice", "stuffed_peppers"],

    ("diabetic_friendly", "breakfast"): ["oatmeal", "chia_pudding", "egg_omelette", "greek_yogurt", "smoothie"],
    ("diabetic_friendly", "lunch"): ["vegetable_stirfry", "quinoa_salad", "lentil_soup", "grilled_veggies", "chickpea_salad"],
    ("diabetic_friendly", "dinner"): ["baked_fish", "chicken_stirfry", "vegetable_curry", "tofu_curry", "stuffed_peppers"],
}

# --------------------------------
# 2. Generate Dataset
# --------------------------------

data = []

for (diet, meal), dishes in dish_map.items():
    for _ in range(120):  # Repeat for better training
        dish = random.choice(dishes)
        data.append([diet, meal, dish])

df = pd.DataFrame(data, columns=["diet_type", "meal_type", "dish"])

# --------------------------------
# 3. Build Model
# --------------------------------

X = df[["diet_type", "meal_type"]]
y = df["dish"]

preprocessor = ColumnTransformer(
    transformers=[("cat", OneHotEncoder(), ["diet_type", "meal_type"])]
)

model = Pipeline(steps=[
    ("preprocessor", preprocessor),
    ("classifier", LogisticRegression(max_iter=2000))
])

X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.2, random_state=42)

model.fit(X_train, y_train)

print("Model Accuracy:", model.score(X_test, y_test))

# --------------------------------
# 4. Save Model
# --------------------------------

joblib.dump(model, "dish_recommender_model_extended.pkl")
print("Model saved as dish_recommender_model_extended.pkl")

# --------------------------------
# 5. Load Model
# --------------------------------

loaded_model = joblib.load("dish_recommender_model_extended.pkl")
print("Model loaded successfully")

# --------------------------------
# 6. Recommendation Function
# --------------------------------

def recommend_dishes(model, diet, meal, top_n=10):
    input_data = pd.DataFrame([[diet, meal]], columns=["diet_type", "meal_type"])
    probs = model.predict_proba(input_data)[0]
    classes = model.named_steps["classifier"].classes_
    top_indices = np.argsort(probs)[-top_n:]
    recommendations = np.random.choice(classes[top_indices], size=top_n, replace=False)
    return recommendations.tolist()

# --------------------------------
# 7. Example Usage
# --------------------------------

print("\nPCOS-Friendly Lunch Recommendations:")
print(recommend_dishes(loaded_model, "pcos_friendly", "lunch"))

print("\nHeart-Healthy Dinner Recommendations:")
print(recommend_dishes(loaded_model, "heart_healthy", "dinner"))

print("\nDiabetic-Friendly Breakfast Recommendations:")
print(recommend_dishes(loaded_model, "diabetic_friendly", "breakfast"))
