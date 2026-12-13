
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/user_model.dart';

class AuthService {
  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  AuthService({
    FirebaseAuth? auth,
    FirebaseFirestore? firestore,
  })  : _auth = auth ?? FirebaseAuth.instance,
        _firestore = firestore ?? FirebaseFirestore.instance;

  // Patient Registration
  Future<UserModel> register(
      String name,
      String email,
      String phone,
      String password,
      ) async {
    final credential =
    await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    final firebaseUser = credential.user!;

    final user = UserModel(
      uid: firebaseUser.uid,
      name: name.trim(),
      email: firebaseUser.email!,
      phone: phone.trim(),
      role: 'patient',
      isActive: true,
    );

    try {
      await _firestore
          .collection('users')
          .doc(user.uid)
          .set(user.toMap());

      return user;
    } catch (e) {
      await firebaseUser.delete();
      rethrow;
    }
  }

  // Logout
  Future<void> logout() async {
    await _auth.signOut();
  }
}
