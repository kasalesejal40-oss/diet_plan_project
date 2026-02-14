from flask import Flask, request, jsonify
from flask_cors import CORS
import pandas as pd
import pickle

app = Flask(__name__)
CORS(app)  # Enable CORS for Flutter web

class DietRecommendationSystem:
    def __init__(self):
        try:
            self.df = pd.read_csv('processed_diet_data.csv')
        except:
            # Create default dataset if file doesn't exist
            self.create_default_dataset()
            
    def create_default_dataset(self):
        dishes_data = [
            [1, "Idli", "Breakfast", 2, 160, 6, 32, 2, 3, "Maintain", "Diabetes,Heart", 18.5, 24.9, "Both", "Veg"],
            [2, "Dosa", "Breakfast", 1, 220, 7, 35, 6, 2, "Weight Gain", "None", 18.5, 29.9, "Both", "Veg"],
            [3, "Poha", "Breakfast", 1, 250, 6, 45, 5, 3, "Weight Loss", "Diabetes", 23, 29.9, "Both", "Veg"],
            [4, "Upma", "Breakfast", 1, 270, 7, 40, 7, 4, "Maintain", "Heart", 18.5, 29.9, "Both", "Veg"],
            [5, "Vegetable Omelette", "Breakfast", 1, 210, 14, 4, 16, 1, "Weight Loss", "None", 23, 34.9, "Both", "Non-Veg"],
            [6, "Besan Chilla", "Breakfast", 2, 260, 12, 30, 8, 5, "Weight Loss", "Diabetes", 23, 34.9, "Both", "Veg"],
            [7, "Sprouts Salad", "Breakfast", 1, 180, 14, 22, 3, 6, "Weight Loss", "Diabetes,PCOS", 23, 40, "Both", "Vegan"],
            [8, "Dal Tadka", "Lunch", 1, 280, 14, 30, 10, 6, "Maintain", "Diabetes", 18.5, 29.9, "Both", "Veg"],
            [9, "Rajma Curry", "Lunch", 1, 300, 15, 40, 6, 8, "Weight Loss", "Diabetes", 23, 34.9, "Both", "Veg"],
            [10, "Chole", "Lunch", 1, 320, 15, 45, 7, 10, "Maintain", "Diabetes", 18.5, 29.9, "Both", "Veg"],
            [11, "Paneer Butter Masala", "Lunch", 1, 420, 18, 20, 32, 2, "Weight Gain", "None", 18.5, 24.9, "Both", "Veg"],
            [12, "Grilled Chicken", "Lunch", 1, 350, 32, 5, 22, 0, "Weight Loss", "Diabetes", 23, 40, "Both", "Non-Veg"],
            [13, "Fish Curry", "Lunch", 1, 330, 28, 8, 20, 0, "Maintain", "Heart", 18.5, 29.9, "Both", "Non-Veg"],
            [14, "Vegetable Khichdi", "Lunch", 1, 290, 11, 38, 6, 5, "Weight Loss", "Diabetes", 23, 34.9, "Both", "Veg"],
            [15, "Roti + Veg Sabzi", "Dinner", 2, 310, 10, 45, 6, 7, "Weight Loss", "Diabetes", 23, 34.9, "Both", "Veg"],
            [16, "Grilled Paneer", "Dinner", 1, 360, 22, 8, 28, 1, "Weight Gain", "None", 18.5, 24.9, "Both", "Veg"],
            [17, "Chicken Soup", "Dinner", 1, 220, 20, 6, 8, 1, "Weight Loss", "Cold,Flu", 23, 40, "Both", "Non-Veg"],
            [18, "Vegetable Stir Fry", "Dinner", 1, 200, 6, 22, 8, 6, "Weight Loss", "Diabetes,Heart", 23, 40, "Both", "Vegan"],
            [19, "Curd Rice", "Dinner", 1, 260, 8, 40, 6, 1, "Maintain", "Gut", 18.5, 29.9, "Both", "Veg"],
        ]
        
        data = []
        for i in range(8):
            for dish in dishes_data:
                new_dish = dish.copy()
                new_dish[0] = len(data) + 1
                data.append(new_dish)
        
        columns = ['Dish_ID', 'Dish_Name', 'Meal_Type', 'Serving_Size', 'Calories_kcal',
                   'Protein_g', 'Carbs_g', 'Fats_g', 'Fiber_g', 'Diet_Goal',
                   'Suitable_For_Disease', 'BMI_Min', 'BMI_Max', 'Gender', 'Diet_Type']
        
        self.df = pd.DataFrame(data, columns=columns)
        
        # Add disease columns
        diseases = {'Diabetes', 'Heart', 'PCOS', 'Cold', 'Flu', 'Gut'}
        for disease in diseases:
            self.df[f'Disease_{disease}'] = self.df['Suitable_For_Disease'].apply(
                lambda x: 1 if disease in str(x) else 0
            )
        
        self.df.to_csv('processed_diet_data.csv', index=False)
        
    def get_recommendations(self, user_profile):
        recommendations = {}
        
        for meal_type in ['Breakfast', 'Lunch', 'Dinner']:
            filtered_df = self.df[self.df['Meal_Type'] == meal_type].copy()
            filtered_df['match_score'] = 0
            
            # Scoring
            filtered_df.loc[filtered_df['Diet_Goal'] == user_profile['diet_goal'], 'match_score'] += 30
            
            bmi_match = (filtered_df['BMI_Min'] <= user_profile['bmi']) & (filtered_df['BMI_Max'] >= user_profile['bmi'])
            filtered_df.loc[bmi_match, 'match_score'] += 25
            
            if user_profile['diet_type'] == 'Veg':
                filtered_df.loc[filtered_df['Diet_Type'] == 'Veg', 'match_score'] += 25
            elif user_profile['diet_type'] == 'Vegan':
                filtered_df.loc[filtered_df['Diet_Type'] == 'Vegan', 'match_score'] += 25
            elif user_profile['diet_type'] == 'Non-Veg':
                filtered_df.loc[filtered_df['Diet_Type'].isin(['Veg', 'Non-Veg']), 'match_score'] += 25
            
            if user_profile['diseases']:
                for disease in user_profile['diseases']:
                    disease_col = f'Disease_{disease}'
                    if disease_col in filtered_df.columns:
                        filtered_df.loc[filtered_df[disease_col] == 1, 'match_score'] += 15
            else:
                filtered_df.loc[filtered_df['Suitable_For_Disease'] == 'None', 'match_score'] += 10
            
            gender_match = (filtered_df['Gender'] == user_profile['gender']) | (filtered_df['Gender'] == 'Both')
            filtered_df.loc[gender_match, 'match_score'] += 5
            
            filtered_df = filtered_df.sort_values('match_score', ascending=False)
            filtered_df = filtered_df.drop_duplicates(subset=['Dish_Name'], keep='first')
            
            top_dishes = filtered_df.nlargest(3, 'match_score')
            
            if len(top_dishes) > 0:
                recommendations[meal_type] = top_dishes[[
                    'Dish_Name', 'Calories_kcal', 'Protein_g', 'Carbs_g', 
                    'Fats_g', 'Fiber_g', 'Serving_Size', 'match_score'
                ]].to_dict('records')
            else:
                recommendations[meal_type] = []
        
        return recommendations

# Initialize recommendation system
recommender = DietRecommendationSystem()

@app.route('/')
def home():
    return jsonify({
        "message": "Diet Recommendation API",
        "status": "running",
        "endpoints": {
            "/health": "Check API health",
            "/recommend": "POST - Get diet recommendations"
        }
    })

@app.route('/health', methods=['GET'])
def health():
    return jsonify({"status": "healthy"})

@app.route('/recommend', methods=['POST'])
def recommend():
    try:
        data = request.get_json()
        
        # Validate input
        required_fields = ['weight', 'height', 'diet_goal', 'gender', 'diet_type']
        for field in required_fields:
            if field not in data:
                return jsonify({"error": f"Missing required field: {field}"}), 400
        
        # Calculate BMI
        weight = float(data['weight'])
        height = float(data['height'])
        bmi = weight / (height ** 2)
        
        # Create user profile
        user_profile = {
            'bmi': bmi,
            'diet_goal': data['diet_goal'],
            'gender': data['gender'],
            'diet_type': data['diet_type'],
            'diseases': data.get('diseases', [])
        }
        
        # Get recommendations
        recommendations = recommender.get_recommendations(user_profile)
        
        return jsonify({
            "success": True,
            "bmi": round(bmi, 2),
            "recommendations": recommendations
        })
        
    except Exception as e:
        return jsonify({"error": str(e)}), 500

if __name__ == '__main__':
    print("="*70)
    print("DIET RECOMMENDATION API SERVER")
    print("="*70)
    print("\nStarting server on http://localhost:5000")
    print("Endpoints:")
    print("  GET  /health - Check API status")
    print("  POST /recommend - Get recommendations")
    print("\nPress Ctrl+C to stop")
    print("="*70)
    app.run(debug=True, host='0.0.0.0', port=5000)
