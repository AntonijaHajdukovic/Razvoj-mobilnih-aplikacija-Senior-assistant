import 'package:flutter/material.dart';
import '../models/user_data.dart';
import 'pill_selection_screen.dart';
import '../widgets/selection_card.dart';

class GenderSelectionScreen extends StatelessWidget {
  final UserData userData;

  const GenderSelectionScreen({
    super.key,
    required this.userData,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Korak 2 od 4",style: TextStyle(
          fontSize: 28,
        ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [

            const SizedBox(height: 40),

            const Text(
              "Odaberite spol",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "To nam pomaže prilagoditi savjete za vas.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 50),

            SelectionCard(
              text: "Muško",
              icon: Icons.person,
              selected: false,
              onTap: () {
                userData.gender = "Muško";

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        PillSelectionScreen(userData: userData),
                  ),
                );
              },
            ),

            const SizedBox(height: 40),

            SelectionCard(
              text: "Žensko",
              icon: Icons.person,
              selected: false,
              onTap: () {
                userData.gender = "Žensko";

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        PillSelectionScreen(userData: userData),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}