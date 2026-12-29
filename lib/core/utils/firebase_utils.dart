import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_app/core/model/event_model.dart';
import 'package:evently_app/core/model/user_model.dart';

class FirebaseUtils {
  static final db = FirebaseFirestore.instance;
  //Users:
  //get Users Collections:
  static CollectionReference<UserModel> getUsersCollection() {
    return db
        .collection(UserModel.collectionName)
        .withConverter<UserModel>(
          fromFirestore: (snapshot, options) =>
              UserModel.fromJson(snapshot.data()!),
          toFirestore: (user, options) => user.toJson(),
        );
  }

  //Write:
  static Future<void> addUserInFirestore(UserModel user) {
    return getUsersCollection().doc(user.id).set(user);
  }

  // Read:
  static Future<UserModel?> readUserFromFirestore(String uID) async {
    var doc = await getUsersCollection().doc(uID).get();
    return doc.data();
  }

  //Events:
  static CollectionReference<EventModel> getEventsCollection() {
    return db
        .collection(EventModel.collectionName)
        .withConverter<EventModel>(
          fromFirestore: (snapshot, options) =>
              EventModel.fromJson(snapshot.data()!),
          toFirestore: (event, options) => event.toJson(),
        );
  }

  static Future<void> addEventInFirestore(EventModel event) async {
    final doc = getEventsCollection().doc();

    event.eventId = doc.id;

    await doc.set(event);
  }

  static Future<List<EventModel>> readEventsFromFirestore(String uID) async {
    final eventsSnapshot = await getEventsCollection()
        .where('userId', isEqualTo: uID)
        .get();

    final favoritesSnapshot = await getFavoriteEventsCollection(uID).get();

    final favoriteIds = favoritesSnapshot.docs.map((doc) => doc.id).toSet();

    return eventsSnapshot.docs.map((doc) {
      final event = doc.data();

      event.isFavorite = favoriteIds.contains(event.eventId);

      return event;
    }).toList();
  }

  static CollectionReference<Map<String, dynamic>> getFavoriteEventsCollection(
    String userId,
  ) {
    return db
        .collection(UserModel.collectionName)
        .doc(userId)
        .collection('FavoriteEvents');
  }

  static Future<void> addFavoriteEvent(String userId, String eventId) {
    return getFavoriteEventsCollection(userId)
        .doc(eventId)
        .set({'eventId': eventId});
  }

  static Future<void> removeFavoriteEvent(String userId, String eventId) {
    return getFavoriteEventsCollection(userId).doc(eventId).delete();
  }
}
