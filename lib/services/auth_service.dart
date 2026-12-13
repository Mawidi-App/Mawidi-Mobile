
import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/user_model.dart';

class AuthService {
  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  Completer<void>? _authOperation;

  AuthService({
    FirebaseAuth? auth,
    FirebaseFirestore? firestore,
  })  : _auth = auth ?? FirebaseAuth.instance,
        _firestore = firestore ?? FirebaseFirestore.instance;

  // Start Authentication Operation
  void _startOperation() {
    if (_authOperation != null) {
      throw StateError('Authentication operation in progress');
    }

    _authOperation = Completer<void>();
  }

  // Finish Authentication Operation
  void _finishOperation() {
    _authOperation?.complete();
    _authOperation = null;
  }

  // Patient Registration
  Future<UserModel> register(
      String name,
      String email,
      String phone,
      String password,
      ) async {
    _startOperation();

    try {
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
        try {
          await firebaseUser.delete();
        } finally {
          await _auth.signOut();
        }

        rethrow;
      }
    } finally {
      _finishOperation();
    }
  }

  // Patient Login
  Future<UserModel> login(
      String email,
      String password,
      ) async {
    _startOperation();

    try {
      final credential =
      await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      try {
        final user = await _getUserData(
          credential.user!.uid,
        );

        if (user == null) {
          throw Exception('User data not found');
        }

        if (!user.isActive) {
          throw Exception('Account is inactive');
        }

        if (!user.canAccessMobile) {
          throw Exception('Access denied');
        }

        return user;
      } catch (e) {
        await _auth.signOut();
        rethrow;
      }
    } finally {
      _finishOperation();
    }
  }

  // Get User Data
  Future<UserModel?> _getUserData(String uid) async {
    final doc = await _firestore
        .collection('users')
        .doc(uid)
        .get();

    if (!doc.exists || doc.data() == null) {
      return null;
    }

    return UserModel.fromMap(
      uid,
      doc.data()!,
    );
  }

  // Authentication State
  Stream<User?> get authStateChanges =>
      _auth.authStateChanges().asyncMap((_) async {
        while (_authOperation != null) {
          await _authOperation!.future;
        }

        return _auth.currentUser;
      }).distinct((previous, next) {
        return previous?.uid == next?.uid;
      });

  // Get Current User
  Future<UserModel?> getCurrentUser() async {
    while (_authOperation != null) {
      await _authOperation!.future;
    }

    final firebaseUser = _auth.currentUser;

    if (firebaseUser == null) {
      return null;
    }

    final user = await _getUserData(firebaseUser.uid);

    if (_auth.currentUser?.uid != firebaseUser.uid) {
      return null;
    }

    if (user == null || !user.canAccessMobile) {
      return null;
    }

    return user;
  }
  // Send Password Reset Email
  Future<void> sendPasswordResetEmail(String email) async {
    await _auth.sendPasswordResetEmail(
      email: email.trim(),
    );
  }

  // Logout
  Future<void> logout() async {
    await _auth.signOut();
  }
}
