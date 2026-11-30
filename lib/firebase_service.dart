import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:mob3_qodri_172_uts_xt/userdata.dart';

class FirebaseService {
  static const String COLLECTION_REF = 'User';
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get userRef =>
      _firestore.collection(COLLECTION_REF);

  // Stream untuk mendapatkan data secara real-time
  Stream<QuerySnapshot> getUserStream() {
    return userRef.snapshots();
  }

  // Fungsi untuk menambah data
  Future<void> tambah(UserData userData) async {
    try {
      await userRef.doc(userData.nama).set({
        'nama': userData.nama,
        'nim': userData.nim,
        'umur': userData.umur,
        'email': userData.email,
        'alamat': userData.alamat,
      });
    } catch (e) {
      print('Error adding user: $e');
      throw e;
    }
  }

  // Fungsi untuk mengupdate data
  Future<void> update(String oldNama, UserData userData) async {
    try {
      await userRef.doc(oldNama).delete();
      await userRef.doc(userData.nama).set({
        'nama': userData.nama,
        'nim': userData.nim,
        'umur': userData.umur,
        'email': userData.email,
        'alamat': userData.alamat,
      });
    } catch (e) {
      print('Error updating user: $e');
      throw e;
    }
  }

  // Fungsi untuk menghapus data
  Future<void> delete(String nama) async {
    try {
      await userRef.doc(nama).delete();
    } catch (e) {
      print('Error deleting user: $e');
      throw e;
    }
  }
}
