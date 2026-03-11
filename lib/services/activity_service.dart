import 'dart:convert';
import 'package:http/http.dart' as http;

class ActivityService {

  Future<String> getActivity() async {

    try {

      final response = await http.get(
        Uri.parse("https://www.thesportsdb.com/api/v1/json/3/all_sports.php"),
      );

      if (response.statusCode == 200) {

        final data = jsonDecode(response.body);

        final sports = data["sports"];

        sports.shuffle();

        return sports[0]["strSport"];

      } else {

        return "Salir a correr";
      }

    } catch (e) {

      return "Hacer ejercicio en casa";
    }

  }
}