import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../model/note_model.dart';

class NoteController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Stream<List<NoteModel>> getNotes() {
    String uid = _auth.currentUser?.uid ?? "";

    return _firestore
        .collection('notes')
        .where('userId', isEqualTo: uid)
        .snapshots()
        .map((snapshot) => snapshot.docs
        .map((doc) => NoteModel.fromMap(doc.data() as Map<String, dynamic>, doc.id))
        .toList());
  }

  Future<void> addNote(String title, String content) async {
    try {
      String uid = _auth.currentUser!.uid;
      await _firestore.collection('notes').add({
        'title': title,
        'content': content,
        'userId': uid,
        'date': Timestamp.now(),
      });
      Get.back();
      Get.snackbar("نجاح", "تمت إضافة الملاحظة");
    } catch (e) {
      Get.snackbar("خطأ", "فشل إضافة الملاحظة: $e");
    }
  }

  Future<void> updateNote(String docId, String newTitle, String newContent) async {
    try {
      await _firestore.collection('notes').doc(docId).update({
        'title': newTitle,
        'content': newContent,
        'date': Timestamp.now(),
      });
      Get.back();
      Get.snackbar("تم", "تم تحديث الملاحظة بنجاح");
    } catch (e) {
      Get.snackbar("خطأ", "فشل التحديث: $e");
    }
  }

  Future<void> deleteNote(String docId) async {
    try {
      await _firestore.collection('notes').doc(docId).delete();
      Get.snackbar("حذف", "تم حذف الملاحظة بنجاح",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Get.theme.colorScheme.error.withOpacity(0.1));
    } catch (e) {
      Get.snackbar("خطأ", "فشل الحذف: $e");
    }
  }
}