import 'package:flutter/material.dart';
import '../models/user_data.dart';
import 'age_selection_screen.dart';
import '../widgets/selection_card.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [

            const SizedBox(height: 120),

            const Icon(
              Icons.health_and_safety,
              size: 100,
              color: Colors.deepPurple,
            ),

            const SizedBox(height: 30),

            const Text(
              "Dobrodošli u\nMoja Rutina",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Moja Rutina je aplikacija koja vam pomaže pratiti dnevne rutine i podsjeća vas na tablete te vam daje korisne savjete za zdrav život.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 28,
                color: Colors.black54,
              ),
            ),

            const Spacer(),

            SelectionCard(
              text: "Krenimo",
              icon: Icons.arrow_forward,
              selected: false,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => AgeSelectionScreen(
                      userData: UserData(),
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }
}