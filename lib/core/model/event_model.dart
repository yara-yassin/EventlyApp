import 'package:flutter/material.dart';

class EventModel {
  final String title;
  final String description;
  final int categoryId;
  final String image;
  final DateTime date;
  final TimeOfDay time;

  EventModel({
    required this.title,
    required this.description,
    required this.categoryId,
    required this.image,
    required this.date,
    required this.time,
  });
}
