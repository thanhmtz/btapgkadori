import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_service.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _service = AuthService();

  User? user;
  bool isLoading = false;

  Future<void> login(String email, String pass) async {
    try {
      isLoading = true;
      notifyListeners();

      user = await _service.login(email, pass);

    } on FirebaseAuthException catch (e) {
      throw e.message ?? "Login error"; // ✅ trả lỗi ra ngoài
    } catch (e) {
      throw "Có lỗi xảy ra";
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> register(String email, String pass) async {
    try {
      isLoading = true;
      notifyListeners();

      user = await _service.register(email, pass);

    } on FirebaseAuthException catch (e) {
      // ✅ BẮT LỖI CỤ THỂ
      if (e.code == 'weak-password') {
        throw "Mật khẩu phải >= 6 ký tự";
      } else if (e.code == 'email-already-in-use') {
        throw "Email đã tồn tại";
      } else if (e.code == 'invalid-email') {
        throw "Email không hợp lệ";
      } else {
        throw e.message ?? "Lỗi đăng ký";
      }

    } catch (e) {
      throw "Có lỗi xảy ra";
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    await _service.logout();
    user = null;
    notifyListeners();
  }
}