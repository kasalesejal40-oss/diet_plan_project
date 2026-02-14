import random
import pandas as pd

rows = []

breakfast_gain = ["banana_milkshake", "oats_milk_nuts", "peanut_butter_toast", "milk_oats"]
breakfast_maintain = ["fruit_oats", "upma", "egg_toast", "idli_sambar"]
breakfast_loss = ["low_sugar_oats", "moong_dal_chilla", "vegetable_poha", "boiled_eggs"]

lunch_gain = ["rice_dal_chicken", "veg_pulao", "rice_egg_curry"]
lunch_maintain = ["veg_thali", "dal_roti", "veg_rice"]
lunch_loss = ["brown_rice_veg", "dal_sabzi", "salad"]

dinner_gain = ["chapati_paneer", "roti_dal"]
dinner_maintain = ["chapati_veg", "roti_sabzi"]
dinner_loss = ["vegetable_soup", "salad", "soup"]

for _ in range(1500):
    age = random.randint(18, 65)
    gender = random.choice(["M", "F"])
    height = round(random.uniform(1.5, 1.85), 2)
    weight = random.randint(45, 100)
    bmi = round(weight / (height ** 2), 1)

    diabetes = 1 if age > 40 and bmi > 25 else random.choice([0, 1])
    high_bp = 1 if bmi > 26 else random.choice([0, 1])
    heart = 1 if age > 45 and bmi > 27 else 0

    if bmi < 18.5:
        goal = "gain"
        breakfast = random.choice(breakfast_gain)
        lunch = random.choice(lunch_gain)
        dinner = random.choice(dinner_gain)
    elif bmi < 25 and diabetes == 0 and high_bp == 0:
        goal = "maintain"
        breakfast = random.choice(breakfast_maintain)
        lunch = random.choice(lunch_maintain)
        dinner = random.choice(dinner_maintain)
    else:
        goal = "loss"
        breakfast = random.choice(breakfast_loss)
        lunch = random.choice(lunch_loss)
        dinner = random.choice(dinner_loss)

    rows.append([
        age, gender, height, weight, bmi,
        diabetes, high_bp, heart,
        goal, breakfast, lunch, dinner
    ])

columns = [
    "age", "gender", "height", "weight", "bmi",
    "diabetes", "high_bp", "heart_disease",
    "goal", "breakfast", "lunch", "dinner"
]

df = pd.DataFrame(rows, columns=columns)
df.to_csv("smart_diet_food_dataset_1500.csv", index=False)

print("Dataset generated: smart_diet_food_dataset_1500.csv")
