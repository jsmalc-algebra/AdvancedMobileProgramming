import 'package:firebase_auth/firebase_auth.dart';
import 'package:mobile_development_project/services/hive_operations.dart';

class AuthService{

  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<void> login(String email, String password) async {
    UserCredential result;

   try{
     result = await _auth.signInWithEmailAndPassword(
         email: email, password: password
     );
   } catch (e) {throw Exception('Wrong email password combination.');}

   if (!result.user!.emailVerified){
     await _auth.signOut();
     throw Exception('Please verify your email before signing in');
   }
   else {await hiveInit(getEmail()!);}
  }

  Future<void> signUp(String email, String password) async {
   await _auth.createUserWithEmailAndPassword(
        email: email, password: password
    );
  }

  Future<User?> checkAuthState() async {
    return _auth.currentUser;
  }

  Future<void> logout() async {
    await _auth.signOut();
  }

  String? getEmail() {
    return _auth.currentUser?.email;
  }

  Future<void> reauthenticateAndDelete(String email, String password) async {
    final credential = EmailAuthProvider.credential(email: email, password: password);
    await _auth.currentUser!.reauthenticateWithCredential(credential);
    await _auth.currentUser?.delete();
  }

  Future<void> emailAuthentication() async {
    await _auth.currentUser!.sendEmailVerification();
  }

  bool isEmailVerified() {
    return _auth.currentUser?.emailVerified ?? false;
  }

  Future<void> resetPassword(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }
}