import 'package:flutter/material.dart';
import 'package:senior_assistant/screens/welcome_screen.dart';
import '../models/user_data.dart';
import 'package:intl/intl.dart';
import '../services/advice_service.dart';

class HomeScreen extends StatelessWidget {
  final UserData userData;

  const HomeScreen({super.key, required this.userData});

  @override
  Widget build(BuildContext context) {

    final now = DateTime.now();

    final todaySentence =
        "Danas je ${DateFormat('EEEE, d. MMMM', 'hr_HR').format(now)}";

    final greeting = _greeting(now.hour);

    final pillText = _pillText();

    final activityAdvice = userData.wantsActivityTips
        ? AdviceService.getActivityAdvice(userData)
        : null;

    final foodAdvice = userData.wantsFoodTips
        ? AdviceService.getFoodAdvice(userData)
        : null;

    final freeAdvice = userData.wantsFreeTimeTips
        ? AdviceService.getFreeTimeAdvice(userData)
        : null;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          "Moja Rutina",
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          TextButton.icon(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const WelcomeScreen(),
                ),
              );
            },
            icon: const Icon(Icons.settings, color: Colors.black),
            label: const Text(
              "Postavke",
              style: TextStyle(
                fontSize: 18,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [

            Text(
              greeting,
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              todaySentence,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w500,
                color: Colors.deepPurple,
              ),
            ),

            const SizedBox(height: 30),

            _todaySection(
              icon: "💊",
              title: "Tablete",
              content: pillText,
            ),

            if (activityAdvice != null)
              _todaySection(
                icon: "💪",
                title: "Aktivnost",
                content: activityAdvice,
              ),

            if (foodAdvice != null)
              _todaySection(
                icon: "🍎",
                title: "Prehrana",
                content: foodAdvice,
              ),

            if (freeAdvice != null)
              _todaySection(
                icon: "🎯",
                title: "Slobodno vrijeme",
                content: freeAdvice,
              ),
          ],
        ),
      ),
    );
  }

  String _greeting(int hour) {
    if (hour < 12) {
      return "Dobro jutro! ☀️";
    } else if (hour < 18) {
      return "Dobar dan! ☀️";
    } else {
      return "Dobra večer! 🌙";
    }
  }

  String _pillText() {
    List<String> pills = [];

    if (userData.takesMorningPill && userData.morningTime != null) {
      pills.add("Ujutro u ${_formatTime(userData.morningTime!)}");
    }

    if (userData.takesAfternoonPill && userData.afternoonTime != null) {
      pills.add("Popodne u ${_formatTime(userData.afternoonTime!)}");
    }

    if (userData.takesEveningPill && userData.eveningTime != null) {
      pills.add("Navečer u ${_formatTime(userData.eveningTime!)}");
    }

    if (pills.isEmpty) {
      return "Danas nemate postavljene podsjetnike.";
    }

    return pills.join("\n");
  }

  String _formatTime(TimeOfDay time) {
    final now = DateTime.now();

    final date = DateTime(
      now.year,
      now.month,
      now.day,
      time.hour,
      time.minute,
    );

    return DateFormat('HH:mm').format(date);
  }

  Widget _todaySection({
    required String icon,
    required String title,
    required String content,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28),
        ),
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Row(
                children: [
                  Text(
                    icon,
                    style: const TextStyle(fontSize: 24),
                  ),

                  const SizedBox(width: 10),

                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              Text(
                content,
                style: const TextStyle(
                  fontSize: 28,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}