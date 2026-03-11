import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // REGISTRAR
  Future<Map<String, dynamic>?> register(
      String name, String email, String password) async {

    try {

      UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      User? user = result.user;

      if (user != null) {

        await _firestore.collection("users").doc(user.uid).set({
          "name": name,
          "email": email,
          "points": 0
        });

        return {
          "uid": user.uid,
          "name": name,
          "email": email,
          "points": 0
        };
      }

      return null;

    } catch (e) {
      print(e);
      return null;
    }
  }

  // LOGIN
  Future<Map<String, dynamic>?> login(String email, String password) async {

    try {

      UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      User? user = result.user;

      if (user != null) {

        DocumentSnapshot doc =
            await _firestore.collection("users").doc(user.uid).get();

        if (doc.exists) {
          return doc.data() as Map<String, dynamic>;
        }

      }

      return null;

    } catch (e) {
      print(e);
      return null;
    }
  }
}