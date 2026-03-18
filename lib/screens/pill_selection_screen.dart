import 'package:flutter/material.dart';
import '../models/user_data.dart';
import 'advice_selection_screen.dart';
import 'package:intl/intl.dart';
import 'package:senior_assistant/services/notification_service.dart';

class PillSelectionScreen extends StatefulWidget {
  final UserData userData;
  const PillSelectionScreen({
    super.key,
    required this.userData
  }
  );
  @override State<PillSelectionScreen> createState() => _PillSelectionScreenState();
}

class _PillSelectionScreenState extends State<PillSelectionScreen> {
  bool morning = false;
  bool afternoon = false;
  bool evening = false;
  bool none = false;
  TimeOfDay? morningTime;
  TimeOfDay? afternoonTime;
  TimeOfDay? eveningTime;

  Future<void> _selectTime(Function(TimeOfDay) onTimeSelected) async {
    final TimeOfDay? picked = await showTimePicker(
      helpText: "Odaberite vrijeme",
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
          child: child!,
        );
      },
    );
    if (picked != null) {
      onTimeSelected(picked);
    }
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
  @override Widget build(BuildContext context) {
    return Scaffold(
      appBar:
      AppBar( title: const Text("Korak 3 od 4",style: TextStyle(
        fontSize: 28,
      ),
      ),
      centerTitle: true,
      ),
      body:
      Padding( padding: const EdgeInsets.symmetric(horizontal: 24),
        child: ListView( children: [
          const SizedBox(height: 40),
          const Text( "Uzimate li tablete?",
            textAlign: TextAlign.center,
            style: TextStyle( fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          const Text( "Podesite vrijeme kada uzimate tablete kako bi vas aplikacija mogla podsjetiti.",
            textAlign: TextAlign.center,
            style: TextStyle( fontSize: 24, color: Colors.black54,
            ),
          ),
          const SizedBox(height: 40),
          _pillCard( "Ujutro", morning, none, () {
            setState(() { morning = !morning;
            }
            );
            }, () { _selectTime((time) { setState(() {
              morningTime = time; }); }); }, morningTime, ),
          const SizedBox(height: 20),
          _pillCard( "Popodne", afternoon, none, () {
            setState(() { afternoon = !afternoon; }); }, () {
            _selectTime((time) {
              setState(() {
                afternoonTime = time; }); }); }, afternoonTime, ),
          const SizedBox(height: 20),
          _pillCard( "Navečer", evening, none, () {
            setState(() { evening = !evening; }); }, () {
            _selectTime((time) { setState(() { eveningTime = time; }); }); }, eveningTime, ),
          const SizedBox(height: 20),
          _pillCardSimple( "Ne uzimam tablete", none, () {
            setState(() { none = !none; if (none) {
              morning = false;
              afternoon = false;
              evening = false;
              morningTime = null;
              afternoonTime = null;
              eveningTime = null;
            }
            });
            },
          ),
          const SizedBox(height: 40),
          SizedBox( width: double.infinity, height: 60,
            child: ElevatedButton(
              onPressed: () async {
                if (none) {
                  widget.userData.takesMorningPill = false;
                  widget.userData.takesAfternoonPill = false;
                  widget.userData.takesEveningPill = false;
                }
                else { widget.userData.takesMorningPill = morning;
                  widget.userData.morningTime = morning ? morningTime : null;
                  widget.userData.takesAfternoonPill = afternoon;
                  widget.userData.afternoonTime = afternoon ? afternoonTime : null;
                  widget.userData.takesEveningPill = evening;
                  widget.userData.eveningTime = evening ? eveningTime : null;
                }
                if (morning && morningTime != null) {
                  await NotificationService.scheduleNotification( morningTime!, "Jutarnja tableta");
                }
                if (afternoon && afternoonTime != null) {
                  await NotificationService.scheduleNotification( afternoonTime!, "Popodnevna tableta");
                }
                if (evening && eveningTime != null) {
                  await NotificationService.scheduleNotification( eveningTime!, "Večernja tableta");
                }
                Navigator.push(
                  context,
                  MaterialPageRoute( builder: (context) => AdviceSelectionScreen(
                      userData: widget.userData),
                  ),
                );
                },
              child: const Text( "Dalje",
                style: TextStyle(fontSize: 26), ), ), ),
          const SizedBox(height: 30),
        ],
        ),
      ),
    );
  }
  Widget _pillCard( String title, bool selected, bool disabled, VoidCallback onTap, VoidCallback onPickTime, TimeOfDay? time, ) {
    return GestureDetector(
      onTap: disabled ? null : onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration:
        BoxDecoration( color: selected ? Colors.deepPurple.shade100 : const Color(0xFFE8E4F0),
          borderRadius: BorderRadius.circular(30),
          border: selected ? Border.all(color: Colors.deepPurple, width: 2) : null,
          boxShadow: const [
            BoxShadow( color: Colors.black12, blurRadius: 6, offset: Offset(0, 3), )
          ],
        ),
        child: Column( children:
        [ Row( mainAxisAlignment: MainAxisAlignment.center,
          children: [ Text( title, style: const TextStyle( fontSize: 26, color: Colors.deepPurple,fontWeight: FontWeight.w500 ),
          ),
          ],
        ),
          if (selected) TextButton( onPressed: onPickTime,
            child: Text(style: const TextStyle( fontSize: 22), time == null ? "Kliknite ovdje da odaberete vrijeme" : "Vrijeme: ${_formatTime(time)}", ),
          ),
        ],
        ),
      ),
    );
  }
  Widget _pillCardSimple( String title, bool selected, VoidCallback onTap, ) {
    return GestureDetector( onTap: onTap, child: Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration( color: selected ? Colors.deepPurple.shade100 : const Color(0xFFE8E4F0),
        borderRadius: BorderRadius.circular(30),
        border: selected ? Border.all(color: Colors.deepPurple, width: 2) : null,
        boxShadow: const [ BoxShadow(
          color: Colors.black12, blurRadius: 6, offset: Offset(0, 3), )
        ],
      ),
      child: Row( mainAxisAlignment: MainAxisAlignment.center,
        children: [ const Text( "Ne uzimam tablete",
          style: TextStyle( fontSize: 26, color: Colors.deepPurple,fontWeight: FontWeight.w500 ),
        ),
        ],
      ),
    ),
    );
  }
}