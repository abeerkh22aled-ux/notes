import 'package:cloud_firestore/cloud_firestore.dart';

class NoteModel {
  String? id;
  String title;
  String content;
  String userId;
  String? imageUrl;
  Timestamp date;

  NoteModel({
    this.id,
    required this.title,
    required this.content,
    required this.userId,
    this.imageUrl,
    required this.date,
  });

  factory NoteModel.fromMap(Map<String, dynamic> map, String docId) {
    return NoteModel(
      id: docId,
      title: map['title'] ?? '',
      content: map['content'] ?? '',
      userId: map['userId'] ?? '',
      imageUrl: map['imageUrl'],
      date: map['date'] ?? Timestamp.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'content': content,
      'userId': userId,
      'imageUrl': imageUrl,
      'date': date,
    };
  }
}