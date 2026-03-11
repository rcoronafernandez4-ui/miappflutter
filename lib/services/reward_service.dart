import 'dart:convert';
import 'package:http/http.dart' as http;

class RewardService {

  static Future<List<dynamic>> getRewards() async {

    final response = await http.get(
      Uri.parse("https://world.openfoodfacts.org/cgi/search.pl?search_terms=chocolate&search_simple=1&action=process&json=1")
    );

    if (response.statusCode == 200) {

      final data = json.decode(response.body);

      List rewards = [];

      for (var item in data["products"].take(10)) {

        rewards.add({
          "name": item["product_name"] ?? "Chocolate",
          "cost": 100,
          "image": item["image_front_url"] ?? ""
        });

      }

      return rewards;

    } else {
      throw Exception("Error cargando recompensas");
    }

  }

}