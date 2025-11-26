import 'package:flutter/material.dart';

class FoodPage extends StatelessWidget {
  const FoodPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Food & Nutrition"),
        backgroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Healthy Meal Suggestions 🍽️",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 20),

            // Meals
            _buildFoodCard(
              meal: "Breakfast",
              details: "Oatmeal with fresh berries & honey",
              icon: Icons.breakfast_dining,
              calories: "350 kcal",
              macros: "25g protein • 60g carbs • 8g fat",
              imagePath: "assets/images/food/breakfast.jpg",
            ),

            _buildFoodCard(
              meal: "Lunch",
              details: "Grilled chicken with veggies & brown rice",
              icon: Icons.lunch_dining,
              calories: "520 kcal",
              macros: "40g protein • 55g carbs • 12g fat",
              imagePath: "assets/images/food/lunch.webp",
            ),

            _buildFoodCard(
              meal: "Dinner",
              details: "Steamed veggies, tofu & quinoa",
              icon: Icons.dinner_dining,
              calories: "410 kcal",
              macros: "30g protein • 45g carbs • 10g fat",
              imagePath: "assets/images/food/dinner.webp",
            ),

            _buildFoodCard(
              meal: "Snacks",
              details: "Greek yogurt with nuts or protein shake",
              icon: Icons.local_drink,
              calories: "180 kcal",
              macros: "18g protein • 10g carbs • 5g fat",
              imagePath: "assets/images/food/snacks.webp",
            ),

            const SizedBox(height: 30),

            _nutritionTipBox(),
          ],
        ),
      ),
    );
  }

  // ---------------- FOOD CARD ----------------
  Widget _buildFoodCard({
    required String meal,
    required String details,
    required IconData icon,
    required String calories,
    required String macros,
    required String imagePath,
  }) {
    return Card(
      color: Colors.grey[900],
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      margin: const EdgeInsets.symmetric(vertical: 12),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            // FOOD IMAGE (ASSET)
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                imagePath,
                height: 70,
                width: 70,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(width: 15),

            // TEXT DETAILS
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    meal,
                    style: const TextStyle(
                      color: Colors.greenAccent,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    details,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    calories,
                    style: const TextStyle(
                      color: Colors.orangeAccent,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Text(
                    macros,
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- NUTRITION TIPS ----------------
  Widget _nutritionTipBox() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.green.withOpacity(0.15),
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "✨ Nutrition Tip",
            style: TextStyle(
              color: Colors.greenAccent,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 10),

          Text(
            "• Drink at least 2–3 liters of water daily.\n"
            "• Eat balanced meals with protein, carbs & fats.\n"
            "• Avoid sugary snacks before workouts.\n"
            "• Choose whole foods over processed foods.",
            style: TextStyle(
              color: Colors.white,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
