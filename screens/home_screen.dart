import 'package:flutter/material.dart';
import '../services/streak_model.dart';
import 'quiz_screen.dart';
import 'analytics_screen.dart';

class HomeScreen extends StatefulWidget {
    @override
    _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
    StreakService streakService = StreakService();

    @override
    void initState() {
        super.initState();
        streakService.updateStreak();
    }

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(title: Text("PrepNow")),
            body: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                    children: [
                        Text("Streak: ${streakService.streak} days"),
                        SizedBox(height: 20),

                        ElevatedButton(
                            child: Text("Start Quiz"),
                            onPressed: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (_) => QuizScreen()),
                                );
                            },
                        ),

                        SizedBox(height: 10),
                        ElevatedButton(
                            child: Text("View Analytics"),
                            onPressed: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (_) => AnalyticsScreen()),
                                );
                            },
                        ),
                    ],
                ),
            ),
        );
    }
}