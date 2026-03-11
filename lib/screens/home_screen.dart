import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../services/activity_service.dart';
import 'rewards_screen.dart';
import 'subir_evidencia_widget.dart';

class HomeScreen extends StatefulWidget {

  final Map<String, dynamic> userData;

  const HomeScreen({
    super.key,
    required this.userData,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  String activity = "Cargando actividad...";
  final ActivityService activityService = ActivityService();

  @override
  void initState() {
    super.initState();
    loadActivity();
    refreshPoints();
  }

  void loadActivity() async {

    String result = await activityService.getActivity();

    setState(() {
      activity = result;
    });

  }

  Future<void> refreshPoints() async {

    String userId = widget.userData["uid"];

    DocumentSnapshot userDoc =
        await FirebaseFirestore.instance
            .collection("users")
            .doc(userId)
            .get();

    setState(() {
      widget.userData["points"] = userDoc["points"];
    });

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xFF020617),

      appBar: AppBar(
        title: const Text("LEVELUPX"),
        centerTitle: true,
        backgroundColor: const Color(0xFF020617),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh,color: Color(0xFF22D3EE)),
            onPressed: refreshPoints,
          )
        ],
      ),

      body: Center(
        child: ConstrainedBox(

          constraints: const BoxConstraints(
            maxWidth: 420,
          ),

          child: SingleChildScrollView(

            child: Column(

              children: [

                const SizedBox(height: 10),

                /// HEADER USUARIO
                Container(

                  margin: const EdgeInsets.symmetric(horizontal: 15),

                  padding: const EdgeInsets.all(20),

                  decoration: BoxDecoration(

                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF22D3EE),
                        Color(0xFF0EA5E9)
                      ],
                    ),

                    borderRadius: BorderRadius.circular(25),

                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF22D3EE).withOpacity(0.4),
                        blurRadius: 20,
                      )
                    ],

                  ),

                  child: Row(

                    children: [

                      const CircleAvatar(
                        radius: 26,
                        backgroundColor: Colors.white,
                        child: Icon(
                          Icons.person,
                          color: Color(0xFF0EA5E9),
                        ),
                      ),

                      const SizedBox(width: 12),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          Text(
                            "Hola ${widget.userData["name"]}",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const Text(
                            "Ready for today's workout 💪",
                            style: TextStyle(
                              color: Colors.white70,
                            ),
                          )

                        ],
                      )

                    ],
                  ),
                ),

                const SizedBox(height: 25),

                /// TARJETA PUNTOS

                Container(

                  margin: const EdgeInsets.symmetric(horizontal: 15),

                  padding: const EdgeInsets.all(20),

                  decoration: BoxDecoration(

                    color: const Color(0xFF0F172A),

                    borderRadius: BorderRadius.circular(22),

                    border: Border.all(
                      color: const Color(0xFF22D3EE).withOpacity(0.4),
                    ),

                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF22D3EE).withOpacity(0.2),
                        blurRadius: 20,
                      )
                    ],
                  ),

                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [

                          const Text(
                            "Tus puntos",
                            style: TextStyle(
                              color: Colors.white70,
                            ),
                          ),

                          Text(
                            "${widget.userData["points"]}",
                            style: const TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF22D3EE),
                            ),
                          ),

                        ],
                      ),

                      const Icon(
                        Icons.star,
                        color: Color(0xFFFACC15),
                        size: 40,
                      )

                    ],
                  ),
                ),

                const SizedBox(height: 25),

                /// TARJETA ACTIVIDAD

                Container(

                  margin: const EdgeInsets.symmetric(horizontal: 15),

                  padding: const EdgeInsets.all(18),

                  decoration: BoxDecoration(

                    color: const Color(0xFF0F172A),

                    borderRadius: BorderRadius.circular(20),

                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black54,
                        blurRadius: 10,
                      )
                    ],

                  ),

                  child: Column(

                    children: [

                      const Row(
                        children: [
                          Icon(Icons.fitness_center,color: Color(0xFF22D3EE)),
                          SizedBox(width: 10),
                          Text(
                            "Actividad fitness recomendada",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      Text(
                        activity,
                        style: const TextStyle(color: Colors.white70),
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 15),

                      ElevatedButton.icon(

                        onPressed: loadActivity,

                        icon: const Icon(Icons.refresh),

                        label: const Text("Nueva actividad"),

                        style: ElevatedButton.styleFrom(

                          backgroundColor: const Color(0xFF22D3EE),

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),

                        ),
                      )

                    ],
                  ),
                ),

                const SizedBox(height: 20),

                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 15),
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0F172A),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const SubirEvidencia(),
                ),

                const SizedBox(height: 20),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),

                  child: SizedBox(
                    width: double.infinity,

                    child: ElevatedButton.icon(

                      onPressed: () {

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const RewardsScreen(),
                          ),
                        );

                      },

                      icon: const Icon(Icons.card_giftcard),

                      label: const Text("Ver recompensas"),

                      style: ElevatedButton.styleFrom(

                        backgroundColor: const Color(0xFFF97316),

                        padding: const EdgeInsets.all(15),

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),

                      ),

                    ),
                  ),
                ),

                const SizedBox(height: 40),

              ],
            ),
          ),
        ),
      ),
    );
  }
}