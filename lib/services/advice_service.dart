import 'package:intl/intl.dart';
import '../models/user_data.dart';

class AdviceService {

  static const Map<String, String> male6070Activity = {
    "ponedjeljak": "Brza šetnja 30 minuta.",
    "utorak": "Vježbe snage za ruke.",
    "srijeda": "Vožnja bicikla 20 minuta.",
    "četvrtak": "Istezanje i mobilnost.",
    "petak": "Lagano planinarenje.",
    "subota": "Vježbe ravnoteže.",
    "nedjelja": "Odmor i lagana šetnja."
  };

  static const Map<String, String> female6070Activity = {
    "ponedjeljak": "Brza šetnja 20 minuta.",
    "utorak": "Lagane vježbe s vlastitom težinom.",
    "srijeda": "Pilates za početnike.",
    "četvrtak": "Istezanje uz glazbu.",
    "petak": "Šetnja s prijateljicom.",
    "subota": "Lagani ples kod kuće.",
    "nedjelja": "Odmor i lagano istezanje."
  };

  static const Map<String, String> male6070Food = {
    "ponedjeljak": "Povećajte unos proteina.",
    "utorak": "Popijte 6-8 čaša vode.",
    "srijeda": "Jedite ribu ili orašaste plodove.",
    "četvrtak": "Smanjite unos soli.",
    "petak": "Dodajte voće u doručak.",
    "subota": "Lagani ručak s povrćem.",
    "nedjelja": "Uživajte u obroku bez žurbe."
  };

  static const Map<String, String> female6070Food = {
    "ponedjeljak": "Pazite na unos kalcija.",
    "utorak": "Popijte dovoljno vode.",
    "srijeda": "Jedite više povrća.",
    "četvrtak": "Smanjite šećer.",
    "petak": "Voće kao međuobrok.",
    "subota": "Lagani obrok s vlaknima.",
    "nedjelja": "Topli obrok s juhom."
  };

  static const Map<String, String> maleFreeTime = {
    "ponedjeljak": "Riješite križaljku.",
    "utorak": "Pročitajte novine.",
    "srijeda": "Nazovite prijatelja.",
    "četvrtak": "Pogledajte dokumentarni film.",
    "petak": "Igrajte društvenu igru.",
    "subota": "Provedite vrijeme u prirodi.",
    "nedjelja": "Posjetite obitelj."
  };

  static const Map<String, String> femaleFreeTime = {
    "ponedjeljak": "Pročitajte knjigu.",
    "utorak": "Nazovite prijateljicu.",
    "srijeda": "Riješite križaljku.",
    "četvrtak": "Pogledajte omiljenu seriju.",
    "petak": "Šetnja s prijateljicom.",
    "subota": "Posjetite obitelj.",
    "nedjelja": "Opustite se uz glazbu."
  };

  static String _today() {
    return DateFormat('EEEE', 'hr_HR').format(DateTime.now()).toLowerCase();
  }

  static String getActivityAdvice(UserData userData) {

    final day = _today();
    if (userData.age == "60 - 70 godina" && userData.gender == "Muško") {
      return male6070Activity[day] ?? "";
    }

    if (userData.age == "60 - 70 godina" && userData.gender == "Žensko") {
      return female6070Activity[day] ?? "";
    }

    if (userData.age == "71-80") {
      return "Lagane vježbe ravnoteže i istezanja 15 minuta.";
    }

    return "Kratka šetnja uz pauze i vježbe disanja.";
  }

  static String getFoodAdvice(UserData userData) {

    final day = _today();

    if (userData.age == "60 - 70 godina" && userData.gender == "Muško") {
      return male6070Food[day] ?? "";
    }

    if (userData.age == "60 - 70 godina" && userData.gender == "Žensko") {
      return female6070Food[day] ?? "";
    }

    if (userData.age == "71-80") {
      return "Jedite manje, ali češće obroke.";
    }

    return "Birajte laganu i lako probavljivu hranu.";
  }

  static String getFreeTimeAdvice(UserData userData) {

    final day = _today();
    if(userData.gender == "Muško") {
      return maleFreeTime[day] ?? "";
    }
    return femaleFreeTime[day] ?? "";
  }

  static String getTodayAdvice(UserData userData) {

    List<String> adviceList = [];

    if (userData.wantsActivityTips) {
      adviceList.add(getActivityAdvice(userData));
    }

    if (userData.wantsFoodTips) {
      adviceList.add(getFoodAdvice(userData));
    }

    if (userData.wantsFreeTimeTips) {
      adviceList.add(getFreeTimeAdvice(userData));
    }

    if (adviceList.isEmpty) {
      return "Niste odabrali savjete.";
    }

    return adviceList.join("\n\n");
  }
}