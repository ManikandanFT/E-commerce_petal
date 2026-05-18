import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/user_model.dart';

class AuthRepository {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<UserModel> login(String email, String password) async {
    UserCredential credential = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', credential.user?.uid ?? 'auth_token');
    
    return UserModel(
      id: credential.user.hashCode,
      username: credential.user?.displayName ?? email.split('@')[0],
      email: email,
      token: credential.user?.uid ?? '',
    );
  }

  Future<UserModel> register(String email, String password) async {
    UserCredential credential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', credential.user?.uid ?? 'auth_token');

    return UserModel(
      id: credential.user.hashCode,
      username: credential.user?.displayName ?? email.split('@')[0],
      email: email,
      token: credential.user?.uid ?? '',
    );
  }

  Future<void> logout() async {
    await _auth.signOut();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
  }

  Future<bool> isLoggedIn() async {
    return _auth.currentUser != null;
  }
}
