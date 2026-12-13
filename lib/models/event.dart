import 'package:cloud_firestore/cloud_firestore.dart';

class Event {
  static const String collectionName = 'Events';
  String eventId;
  String title;
  String image;
  String desc;
  String eventName;
  DateTime eventDate;
  String eventTime;

  Event({
    this.eventId='',
    required this.title,
    required this.desc,
    required this.image,
    required this.eventDate,
    required this.eventName,
    required this.eventTime,
  });

  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      eventId: json['eventId'],
      title: json['title'],
      desc: json['desc'],
      image: json['image'],
      eventDate: (json['eventDate'] as Timestamp).toDate(),
      eventName: json['eventName'],
      eventTime: json['eventTime'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'eventId':eventId,
      'title': title,
      'desc': desc,
      'image': image,
      'eventDate': eventDate,
      'eventName': eventName,
      'eventTime': eventTime,
    };
  }
}
