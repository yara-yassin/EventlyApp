import 'package:evently_app/core/model/event_model.dart';
import 'package:flutter/material.dart';

class EventProvider extends ChangeNotifier {
  List<EventModel> events = [];

  void addEvent(EventModel newEvent) {
    events.add(newEvent);
    notifyListeners();
  }

  void updateEvents(List<EventModel> newEvents) {
    events = newEvents;
    notifyListeners();
  }

  void clearEvents() {
    events = [];
    notifyListeners();
  }
}
