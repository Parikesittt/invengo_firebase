import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseAuthDataSource {
  final fb.FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  FirebaseAuthDataSource({
    fb.FirebaseAuth? firebaseAuth,
    FirebaseFirestore? firestore,
  })  : _auth = firebaseAuth ?? fb.FirebaseAuth.instance,
        _firestore = firestore ?? FirebaseFirestore.instance;

  // Auth
  Stream<fb.User?> authStateChanges() => _auth.authStateChanges();
  Future<fb.UserCredential> signUp(String email, String password) => _auth.createUserWithEmailAndPassword(email: email, password: password);
  Future<fb.UserCredential> signIn(String email, String password) => _auth.signInWithEmailAndPassword(email: email, password: password);
  Future<void> signOut() => _auth.signOut();
  fb.User? get currentUser => _auth.currentUser;

  // Firestore profile
  Future<void> createUserDocument(String uid, Map<String, dynamic> data) {
    return _firestore.collection('users').doc(uid).set(data, SetOptions(merge: true));
  }

  Future<void> updateUserDocument(String uid, Map<String, dynamic> data) {
    return _firestore.collection('users').doc(uid).update(data);
  }

  Future<DocumentSnapshot<Map<String, dynamic>>> getUserDocument(String uid) {
    return _firestore.collection('users').doc(uid).get();
  }

  Stream<DocumentSnapshot<Map<String, dynamic>>> streamUserDocument(String uid) {
    return _firestore.collection('users').doc(uid).snapshots();
  }
}
