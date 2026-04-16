import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<User?> login(String email, String pass) async {
    var res = await _auth.signInWithEmailAndPassword(
        email: email, password: pass);
    return res.user;
  }

  Future<User?> register(String email, String pass) async {
    var res = await _auth.createUserWithEmailAndPassword(
        email: email, password: pass);
    return res.user;
  }

  Future<void> logout() async {
    await _auth.signOut();
  }
}