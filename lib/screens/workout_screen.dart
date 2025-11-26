import 'package:flutter/material.dart';
import 'dart:async';

class WorkoutPage extends StatefulWidget {
  const WorkoutPage({super.key});

  @override
  State<WorkoutPage> createState() => _WorkoutPageState();
}

class _WorkoutPageState extends State<WorkoutPage> {
  int _selectedIndex = -1;
  int _secondsLeft = 0;
  int _totalDuration = 0;
  bool _isPaused = false;

  Timer? _timer;

  final List<Map<String, dynamic>> workouts = [
    {
      'name': 'Push-Ups',
      'duration': 30,
      'description': 'Strengthen chest, triceps, and shoulders.',
      'icon': Icons.fitness_center,
    },
    {
      'name': 'Bodyweight Squats',
      'duration': 45,
      'description': 'Build lower body strength and balance.',
      'icon': Icons.accessibility_new,
    },
    {
      'name': 'Plank Hold',
      'duration': 60,
      'description': 'Engage your core and improve posture.',
      'icon': Icons.self_improvement,
    },
    {
      'name': 'Jumping Jacks',
      'duration': 40,
      'description': 'Boost endurance and warm up muscles.',
      'icon': Icons.directions_run,
    },
    {
      'name': 'Lunges',
      'duration': 45,
      'description': 'Strengthen legs and glutes evenly.',
      'icon': Icons.directions_walk,
    },
  ];

  void _startTimer(int index, int seconds) {
    _timer?.cancel();
    setState(() {
      _selectedIndex = index;
      _secondsLeft = seconds;
      _totalDuration = seconds;
      _isPaused = false;
    });

    _runTimer();
  }

  void _runTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsLeft > 0 && !_isPaused) {
        setState(() => _secondsLeft--);
      } else if (_secondsLeft == 0) {
        timer.cancel();
        setState(() => _selectedIndex = -1);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("${workouts[_selectedIndex]['name']} completed! 🎉"),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    });
  }

  void _pauseTimer() {
    setState(() => _isPaused = true);
  }

  void _resumeTimer() {
    setState(() => _isPaused = false);
  }

  void _stopTimer() {
    _timer?.cancel();
    setState(() {
      _selectedIndex = -1;
      _isPaused = false;
      _secondsLeft = 0;
      _totalDuration = 0;
    });
  }

  void _resetTimer() {
    setState(() {
      _secondsLeft = _totalDuration;
      _isPaused = false;
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Bodyweight Workouts"),
        backgroundColor: Colors.black,
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: workouts.length,
        itemBuilder: (context, index) {
          final workout = workouts[index];
          final isActive = _selectedIndex == index;

          return Card(
            color: Colors.grey[900],
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            margin: const EdgeInsets.only(bottom: 16),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(workout['icon'], color: Colors.white, size: 40),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          workout['name'],
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ),
                      if (isActive)
                        Text(
                          "$_secondsLeft s",
                          style: const TextStyle(
                            color: Colors.greenAccent,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    workout['description'],
                    style:
                        const TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                  const SizedBox(height: 10),

                  // ACTION BUTTONS
                  if (!isActive) ...[
                    ElevatedButton(
                      onPressed: () =>
                          _startTimer(index, workout['duration']),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey[800],
                        foregroundColor: Colors.white,
                      ),
                      child: Text("Start (${workout['duration']}s)"),
                    )
                  ] else ...[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // PAUSE / RESUME
                        ElevatedButton(
                          onPressed: _isPaused ? _resumeTimer : _pauseTimer,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blueAccent,
                            foregroundColor: Colors.white,
                          ),
                          child: Text(_isPaused ? "Resume" : "Pause"),
                        ),

                        // RESET
                        ElevatedButton(
                          onPressed: _resetTimer,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orangeAccent,
                            foregroundColor: Colors.white,
                          ),
                          child: const Text("Reset"),
                        ),

                        // STOP
                        ElevatedButton(
                          onPressed: _stopTimer,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.redAccent,
                            foregroundColor: Colors.white,
                          ),
                          child: const Text("Stop"),
                        ),
                      ],
                    )
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
