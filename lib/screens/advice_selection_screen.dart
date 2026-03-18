import 'package:flutter/material.dart';
import '../models/user_data.dart';
import 'home_screen.dart';
import '../services/storage_service.dart';
import '../widgets/selection_card.dart';

class AdviceSelectionScreen extends StatefulWidget {
  final UserData userData;
  const AdviceSelectionScreen({
    super.key,
    required this.userData}
      );
  @override State<AdviceSelectionScreen> createState() =>
      _AdviceSelectionScreenState();
}

class _AdviceSelectionScreenState extends State<AdviceSelectionScreen> {
  bool activity = false;
  bool food = false;
  bool freeTime = false;
  Future<void> _finishSetup() async {
    widget.userData.wantsActivityTips = activity;
    widget.userData.wantsFoodTips = food;
    widget.userData.wantsFreeTimeTips = freeTime;

    try {
      await StorageService.saveUserData(widget.userData);
    }
    catch (e) {
      debugPrint("Greška pri spremanju: $e");
    }

    if (!mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) =>
            HomeScreen(userData: widget.userData),
      ),
          (route) => false,
    );
  }

  @override Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      title: const Text("Korak 4 od 4",
        style: TextStyle(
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
          const Text( "Odabir savjeta",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          const Text( "Odaberite koje savjete želite primati.",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 24,
              color: Colors.black54,
            ),
          ),

          const SizedBox(height: 40),

            SelectionCard(
            text: "Savjeti za aktivnost",
            icon: Icons.fitness_center,
            selected: activity,
            onTap: () {
              setState(() {
                activity = !activity;
              });
            },
          ),

          const SizedBox(height: 30),

          SelectionCard(
            text: "Savjeti za prehranu",
            icon: Icons.restaurant,
            selected: food,
            onTap: () {
              setState(() {
                food = !food;
              });
            },
          ),

          const SizedBox(height: 30),

          SelectionCard(
            text: "Savjeti za slobodno vrijeme",
            icon: Icons.self_improvement,
            selected: freeTime,
            onTap: () {
              setState(() {
                freeTime = !freeTime;
              });
            },
          ),

          const Spacer(),
          SizedBox(
            width: double.infinity,
            height: 60,
            child: ElevatedButton(
            onPressed: _finishSetup,
            child: const Text(
              "Završi",
              style: TextStyle(fontSize: 26),
            ),
          ),
          ),

          const SizedBox(height: 20), ],
        ),
      ),
    );
  }
}