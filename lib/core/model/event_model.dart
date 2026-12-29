import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class EventModel {
  static const String collectionName = 'Events';

  String? userId;
  String? eventId;
  String? title;
  String? description;
  int? categoryId;
  String? image;
  DateTime? date;
  TimeOfDay? time;
  bool isFavorite;

  EventModel({
    required this.userId,
    required this.eventId,
    required this.title,
    required this.description,
    required this.categoryId,
    required this.image,
    required this.date,
    required this.time,
    this.isFavorite = false,
  });

  EventModel.fromJson(Map<String, dynamic> data)
    : this(
        userId: data['userId'] as String?,
        eventId: data['eventId'] as String?,
        title: data['title'] as String?,
        categoryId: data['categoryId'] as int?,
        image: data['image'] as String?,
        description: data['description'] as String?,
        date: (data['date'] as Timestamp?)?.toDate(),
        time: data['time'] == null
            ? null
            : TimeOfDay(
                hour: data['time']['hour'] as int,
                minute: data['time']['minute'] as int,
              ),
        isFavorite: data['isFavorite'] as bool? ?? false,
      );

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'eventId': eventId,
      'title': title,
      'categoryId': categoryId,
      'image': image,
      'description': description,
      'date': date == null ? null : Timestamp.fromDate(date!),
      'time': time == null
          ? null
          : {'hour': time!.hour, 'minute': time!.minute},
    };
  }
}
