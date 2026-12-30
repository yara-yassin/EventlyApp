import 'package:evently_app/core/model/event_model.dart';
import 'package:flutter/material.dart';

import '../utils/firebase_utils.dart';

class EventProvider extends ChangeNotifier {
  List<EventModel> events = [];
  bool isLoading = false;
  List<EventModel> get favoriteEvents {
    return events.where((event) => event.isFavorite).toList();
  }

  Future<void> loadEvents(String userId) async {
    isLoading = true;
    notifyListeners();

    try {
      events = await FirebaseUtils.readEventsFromFirestore(userId);
    } catch (e) {
      debugPrint('Load Events Error: $e');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void addEvent(EventModel newEvent) {
    events.add(newEvent);
    notifyListeners();
  }

  void updateEvents(List<EventModel> newEvents) {
    events = newEvents;
    notifyListeners();
  }

  Future<void> toggleFavorite(EventModel event, String userId) async {
    final index = events.indexWhere((item) => item.eventId == event.eventId);

    if (index == -1 || event.eventId == null) return;

    final currentEvent = events[index];
    final newFavoriteState = !currentEvent.isFavorite;

    currentEvent.isFavorite = newFavoriteState;
    notifyListeners();

    try {
      if (newFavoriteState) {
        await FirebaseUtils.addFavoriteEvent(userId, currentEvent.eventId!);
      } else {
        await FirebaseUtils.removeFavoriteEvent(userId, currentEvent.eventId!);
      }
    } catch (e) {
      currentEvent.isFavorite = !newFavoriteState;
      notifyListeners();

      debugPrint('Toggle Favorite Error: $e');
    }
  }

  void clearEvents() {
    events = [];
    isLoading = false;
    notifyListeners();
  }
}
