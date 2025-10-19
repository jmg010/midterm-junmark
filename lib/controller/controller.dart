import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Create a new user
  Future<void> createUser(Map<String, dynamic> userData) async {
    try {
      await _firestore.collection('users').add(userData);
    } catch (e) {
      print('Error creating user: $e');
      rethrow;
    }
  }

  // Read all users
  Stream<QuerySnapshot> getUsers() {
    return _firestore.collection('users').snapshots();
  }

  // Update user
  Future<void> updateUser(String docId, Map<String, dynamic> newData) async {
    try {
      await _firestore.collection('users').doc(docId).update(newData);
    } catch (e) {
      print('Error updating user: $e');
      rethrow;
    }
  }

  // Delete user
  Future<void> deleteUser(String docId) async {
    try {
      await _firestore.collection('users').doc(docId).delete();
    } catch (e) {
      print('Error deleting user: $e');
      rethrow;
    }
  }
}
