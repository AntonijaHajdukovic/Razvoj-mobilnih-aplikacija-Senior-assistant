import 'package:flutter/material.dart';
import '../models/user_data.dart';
import 'gender_selection_screen.dart';
import '../widgets/selection_card.dart';

class AgeSelectionScreen extends StatefulWidget {
  final UserData userData;

  const AgeSelectionScreen({super.key, required this.userData});

  @override
  State<AgeSelectionScreen> createState() => _AgeSelectionScreenState();
}

class _AgeSelectionScreenState extends State<AgeSelectionScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Korak 1 od 4",style: TextStyle(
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
              "Odaberite vašu dob",
              textAlign: TextAlign.center,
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
              text: "60 - 70 godina",
              icon: Icons.person,
              selected: false,
              onTap: () {
                widget.userData.age = "60 - 70 godina";

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        GenderSelectionScreen(userData: widget.userData),
                  ),
                );
              },
            ),

            const SizedBox(height: 30),

            SelectionCard(
              text: "71 - 80 godina",
              icon: Icons.person,
              selected: false,
              onTap: () {
                widget.userData.age = "71 - 80 godina";

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        GenderSelectionScreen(userData: widget.userData),
                  ),
                );
              },
            ),

            const SizedBox(height: 30),

            SelectionCard(
              text: "80+ godina",
              icon: Icons.person,
              selected: false,
              onTap: () {
                widget.userData.age = "80+ godina";

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        GenderSelectionScreen(userData: widget.userData),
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