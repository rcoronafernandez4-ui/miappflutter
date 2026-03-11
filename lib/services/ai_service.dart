import 'dart:async';

class AiService {
  Future<bool> validateImage() async {
    await Future.delayed(const Duration(seconds: 2));
    return true; 
  }
}