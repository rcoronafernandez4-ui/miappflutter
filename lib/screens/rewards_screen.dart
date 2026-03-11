import 'package:flutter/material.dart';
import '../services/reward_service.dart';

class RewardsScreen extends StatefulWidget {
  const RewardsScreen({super.key});

  @override
  State<RewardsScreen> createState() => _RewardsScreenState();
}

class _RewardsScreenState extends State<RewardsScreen> {

  List rewards = [];
  bool loading = true;

  int userPoints = 500;

  @override
  void initState() {
    super.initState();
    loadRewards();
  }

  void loadRewards() async {

    final data = await RewardService.getRewards();

    setState(() {
      rewards = data;
      loading = false;
    });

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xFF020617),

      appBar: AppBar(
        title: const Text("Recompensas"),
        centerTitle: true,
        backgroundColor: const Color(0xFF020617),
      ),

      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Column(

              children: [

                const SizedBox(height: 15),

                Container(

                  margin: const EdgeInsets.all(16),

                  padding: const EdgeInsets.all(18),

                  decoration: BoxDecoration(

                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF22D3EE),
                        Color(0xFF0EA5E9)
                      ],
                    ),

                    borderRadius: BorderRadius.circular(20),

                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF22D3EE).withOpacity(0.4),
                        blurRadius: 20,
                      )
                    ],
                  ),

                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [

                      const Icon(
                        Icons.stars,
                        color: Colors.white,
                        size: 30,
                      ),

                      const SizedBox(width: 10),

                      Text(
                        "Puntos: $userPoints",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold
                        ),
                      ),

                    ],
                  ),
                ),

                Expanded(
                  child: ListView.builder(

                    itemCount: rewards.length,

                    itemBuilder: (context, index) {

                      final reward = rewards[index];

                      int cost = (reward["cost"] as num).toInt();

                      return Container(

                        margin: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8
                        ),

                        decoration: BoxDecoration(

                          color: const Color(0xFF0F172A),

                          borderRadius: BorderRadius.circular(18),

                          border: Border.all(
                            color: const Color(0xFF22D3EE).withOpacity(0.3)
                          ),

                        ),

                        child: ListTile(

                          contentPadding: const EdgeInsets.all(12),

                          leading: ClipRRect(

                            borderRadius: BorderRadius.circular(10),

                            child: Image.network(
                              reward["image"],
                              width: 60,
                              height: 60,
                              fit: BoxFit.cover,
                            ),

                          ),

                          title: Text(
                            reward["name"],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.white
                            ),
                          ),

                          subtitle: Text(
                            "Costo: $cost puntos",
                            style: const TextStyle(
                              color: Colors.white70
                            ),
                          ),

                          trailing: ElevatedButton(

                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFF97316),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)
                              )
                            ),

                            onPressed: () {

                              if (userPoints >= cost) {

                                setState(() {
                                  userPoints -= cost;
                                });

                                ScaffoldMessenger.of(context).showSnackBar(

                                  SnackBar(
                                    content: Text(
                                      "Canjeaste ${reward["name"]}"
                                    ),
                                  ),

                                );

                              } else {

                                ScaffoldMessenger.of(context).showSnackBar(

                                  const SnackBar(
                                    content: Text(
                                      "No tienes suficientes puntos"
                                    ),
                                  ),

                                );

                              }

                            },

                            child: const Text("Canjear"),

                          ),

                        ),

                      );

                    },

                  ),
                ),

              ],

            ),

    );

  }

}