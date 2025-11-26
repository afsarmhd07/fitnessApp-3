import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final Color accent = const Color(0xFFB8FF00);

  @override
  Widget build(BuildContext context) {
    final workouts = [
      {
        'title': 'Full Body Burn',
        'duration': '45 min',
        'image': 'assets/images/fatburn2.jpg',
        
      },
      {
        'title': 'Leg Day',
        'duration': '30 min',
        'image': 'assets/images/leg_workout.webp',
      },
      {
        'title': 'Yoga Flow',
        'duration': '25 min',
        'image': 'assets/images/yoga.jpg',
      },
      {
        'title': 'HIIT Blast',
        'duration': '20 min',
        'image': 'assets/images/hiit_workout.jpg',
      },
      {
        'title': 'Squat Exercise',
        'duration': '10 min',
        'image': 'assets/images/squat.jpg',
      },
      {
        'title': 'Core Crusher',
        'duration': '15 min',
        'image': 'assets/images/core.webp',
      },
      {
        'title': 'Stretch & Recover',
        'duration': '20 min',
        'image': 'assets/images/exercise.jpg',
      },
      {
        'title': 'Morning Cardio',
        'duration': '30 min',
        'image': 'assets/images/cardio.jpg',
      },
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            const Text(
              "Discover A Healthier,\nStronger You.",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 20),

            // ✅ Fat burning + calories + protein summary card
            Container(
              decoration: BoxDecoration(
                color: Colors.grey[900],
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  CircularPercentIndicator(
                    radius: 45,
                    lineWidth: 8,
                    percent: 0.7, // 70% fat burned
                    progressColor: accent,
                    backgroundColor: Colors.grey[800]!,
                    center: const Text(
                      "70%",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    footer: const Padding(
                      padding: EdgeInsets.only(top: 8.0),
                      child: Text(
                        "Fat Burn",
                        style: TextStyle(color: Colors.white70),
                      ),
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "🔥 480 kcal burned",
                        style: TextStyle(color: Colors.white),
                      ),
                      SizedBox(height: 6),
                      Text(
                        "🎯 120 kcal left",
                        style: TextStyle(color: Colors.white70, fontSize: 13),
                      ),
                      SizedBox(height: 6),
                      Text(
                        "🍗 Proteins: 85g / 100g",
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // ✅ Weekly progress chart
            const Text(
              "Weekly Progress",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              flex: 1,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey[900],
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.all(12),
                child: LineChart(
                  LineChartData(
                    backgroundColor: Colors.grey[900],
                    gridData: FlGridData(show: false),
                    titlesData: FlTitlesData(
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          interval: 1,
                          getTitlesWidget: (value, _) {
                            const days = [
                              "Mon",
                              "Tue",
                              "Wed",
                              "Thu",
                              "Fri",
                              "Sat",
                              "Sun"
                            ];
                            return Text(
                              days[value.toInt() % 7],
                              style: const TextStyle(
                                  color: Colors.white70, fontSize: 10),
                            );
                          },
                        ),
                      ),
                      topTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      rightTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                    ),
                    borderData: FlBorderData(show: false),
                    lineBarsData: [
                      LineChartBarData(
                        isCurved: true,
                        color: accent,
                        barWidth: 3,
                        dotData: FlDotData(show: false),
                        spots: const [
                          FlSpot(0, 2),
                          FlSpot(1, 3),
                          FlSpot(2, 2.5),
                          FlSpot(3, 3.8),
                          FlSpot(4, 4.2),
                          FlSpot(5, 4.8),
                          FlSpot(6, 5),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Today's Workouts",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 10),

            // ✅ Workout Grid
            Expanded(
              flex: 2,
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // 2 per row
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.85,
                ),
                itemCount: workouts.length,
                itemBuilder: (context, index) {
                  final workout = workouts[index];
                  return _buildWorkoutCard(
                    workout['title']!,
                    workout['duration']!,
                    workout['image']!,
                    accent,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWorkoutCard(
      String title, String duration, String imagePath, Color accent) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            child: Image.asset(
              imagePath,
              height: 140,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  duration,
                  style: const TextStyle(color: Colors.white54),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
