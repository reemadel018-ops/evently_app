import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';

class Event {
  static const String collectionName = 'Events';
  String eventId;
  int id;
  String title;
  String image;
  String desc;
  String eventName;
  DateTime eventDate;
  String eventTime;
  List<String> usersFav;

  Event({
    this.eventId = '',
    required this.id,
    required this.title,
    required this.desc,
    required this.image,
    required this.eventDate,
    required this.eventName,
    required this.eventTime,
    this.usersFav = const [],
  });

  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      eventId: json['eventId'],
      id: json['id'],
      title: json['title'],
      desc: json['desc'],
      image: json['image'],
      eventDate: (json['eventDate'] as Timestamp).toDate(),
      eventName: json['eventName'],
      eventTime: json['eventTime'],
      usersFav:
          (json['usersFav']?.map<String>((e) {
            return e.toString();
          }).toList()) ??
          [],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'eventId': eventId,
      'id': id,
      'title': title,
      'desc': desc,
      'image': image,
      'eventDate': eventDate,
      'eventName': eventName,
      'eventTime': eventTime,
      'usersFav': usersFav,
    };
  }
}
