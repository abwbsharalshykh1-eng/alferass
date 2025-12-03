import 'dart:convert';

//import 'package:flutter/material.dart';
import 'package:note_app/main.dart';
import 'package:note_app/model/noteModel.dart';

class LocalDataSourse {
  static String CACHED_NOTES = "CACHED_NOTES";
  static Future<bool> addNote(NoteModel newNote) async {
    //sharedPreferences!.setString(key, value)
    try {
      final notes = await getNotes();
      notes.add(newNote);

      saveAllNotes(notes);

      return true;
    } catch (e) {
      print("Error: $e");
      return false;
    }
  }

  static Future<bool> deleteNote(String id) async {
    try {
      List<NoteModel> notes = await getNotes();
      notes.removeWhere((element) => element.id == id);
      saveAllNotes(notes);
      return true;
    } catch (e) {
      return false;
    }
  }

  static Future<bool> updateNote(String id, NoteModel newNote) async {
    try {
      List<NoteModel> notes = await getNotes();
      notes = notes.map<NoteModel>((e) => e.id == id ? newNote : e).toList();
      saveAllNotes(notes);
      return true;
    } catch (e) {
      return false;
    }
  }

  static Future<List<NoteModel>> getNotes() {
    final jsonData = sharedPreferences!.getString(CACHED_NOTES);

    if (jsonData == null) {
      return Future.value([]);
    } else {
      List jsonTolist = jsonDecode(jsonData);
      return Future.value(
        jsonTolist
            .map<NoteModel>((jsonNote) => NoteModel.fromJson(jsonNote))
            .toList(),
      );
    }
  }

  static saveAllNotes(List<NoteModel> notes) {
    final ListToJson = notes.map((e) => e.toJson()).toList();
    final jsonNotes = jsonEncode(ListToJson);
    sharedPreferences!.setString(CACHED_NOTES, jsonNotes);
  }
}
