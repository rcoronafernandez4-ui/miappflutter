import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SubirEvidencia extends StatefulWidget {
  const SubirEvidencia({super.key});

  @override
  State<SubirEvidencia> createState() => _SubirEvidenciaState();
}

class _SubirEvidenciaState extends State<SubirEvidencia> {

  final ImagePicker _picker = ImagePicker();

  Future<void> tomarFoto() async {

    final XFile? foto = await _picker.pickImage(
      source: ImageSource.camera,
    );

    if (foto == null) return;

    final user = FirebaseAuth.instance.currentUser;

    if (user == null) return;

    /// Guardar evidencia
    await FirebaseFirestore.instance.collection("evidencias").add({
      "userId": user.uid,
      "actividad": "Actividad completada",
      "foto": foto.path,
      "fecha": FieldValue.serverTimestamp()
    });

    /// SUMAR PUNTOS
    final userRef =
        FirebaseFirestore.instance.collection("users").doc(user.uid);

    final doc = await userRef.get();

    int puntosActuales = 0;

    if (doc.exists) {
      puntosActuales = doc.data()?["points"] ?? 0;
    }

    await userRef.set({
      "points": puntosActuales + 50
    }, SetOptions(merge: true));

    /// MENSAJE
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Evidencia subida +50 puntos"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Container(

      padding: const EdgeInsets.all(15),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),

      child: Column(

        children: [

          const Text(
            "Subir evidencia",
            style: TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          ElevatedButton.icon(

            onPressed: tomarFoto,

            icon: const Icon(Icons.camera_alt),

            label: const Text("Tomar foto"),

          )

        ],
      ),
    );
  }
}