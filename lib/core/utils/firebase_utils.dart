import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_app/core/model/user_model.dart';

class FirebaseUtils {
  static final db = FirebaseFirestore.instance;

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
    //collection:
    // var collectionRef = getUsersCollection();

    //document:
    // DocumentReference<UserModel> docRef = collectionRef.doc(user.id);

    //add user in firebase:

    // return docRef.set(user);
    return getUsersCollection().doc(user.id).set(user);
  }

  // Read:
  static Future<UserModel?> readUserFromFirestore(String uID) async {
    var doc = await getUsersCollection().doc(uID).get();
    return doc.data();
  }
}
