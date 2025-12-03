import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Database {
  static Future addNoteappDetails(
    Map<String, dynamic> noteappMapInfo,
    String id,
  ) async {
    return await FirebaseFirestore.instance
        .collection("Noteapp")
        .doc(id)
        .set(noteappMapInfo);
  }

  static Future<Stream<QuerySnapshot>> getNoteappDateils() async {
    return await FirebaseFirestore.instance.collection("Noteapp").snapshots();
  }

  static Future updateNoteappDetails(
    String id,
    Map<String, dynamic> updateInfoMap,
  ) async {
    return await FirebaseFirestore.instance
        .collection("Noteapp")
        .doc(id)
        .update(updateInfoMap);
  }

  static Future deleteNoteappDetails(String id) async {
    return await FirebaseFirestore.instance
        .collection("Noteapp")
        .doc(id)
        .delete();
  }
}
