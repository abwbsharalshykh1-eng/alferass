//import 'package:flutter/foundation.dart';

//import 'package:flutter/widgets.dart';

class NoteModel {
  final String id;
  final String title;
  final String content;
  final String date;
  final String time;

  NoteModel({
    required this.id,
    required this.content,
    required this.date,
    required this.time,
    required this.title,
  });
  factory NoteModel.fromJson(json){
return NoteModel(
id:json['id']  ,
title:json['title'],
date:json['date'],
content:json['content'],
time:json['time'],
);

  }
  toJson(){
    return{
      'id':id,
      'title':title,
      'date':date,
      'content':content,
      'time':time,
    };
  }
 }
