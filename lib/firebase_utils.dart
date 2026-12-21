import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_app/models/event.dart';
import 'package:evently_app/models/my_user.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class FirebaseUtils {
  static CollectionReference<MyUser> getUsersCollection() {
    return FirebaseFirestore.instance
        .collection(MyUser.collectionName)
        .withConverter<MyUser>(
          fromFirestore: (snapshot, options) =>
              MyUser.fromJson(snapshot.data()!),
          toFirestore: (user, options) => user.toJson(),
        );
  }

  static CollectionReference<Event> getEventCollection() {
    return FirebaseFirestore.instance
        .collection(Event.collectionName)
        .withConverter<Event>(
          fromFirestore: (snapshot, options) =>
              Event.fromJson(snapshot.data()!),
          toFirestore: (value, options) => value.toMap(),
        );
  }

  static Future<void> addUserInFireStore(MyUser myUser) {
    CollectionReference<MyUser> collectionRef = getUsersCollection();

    DocumentReference<MyUser> docRef = collectionRef.doc(myUser.id);
    return docRef.set(myUser);
  }

  static Future<MyUser?> getUserFromFireStore(String uId) async {
    var doc = await getUsersCollection().doc(uId).get();
    return doc.data();
  }

  static Stream<DocumentSnapshot<Event>> getEventStream(String eventId) {
    return getEventCollection().doc(eventId).snapshots();
  }

  static Future<void> updateEvent(Event event) {
    return getEventCollection().doc(event.eventId).update(event.toMap());
  }

  static Future<void> deleteEvent(String eventId) {
    return getEventCollection().doc(eventId).delete();
  }

  static bool _googleInitialized = false;

  static Future<MyUser?> signInWithGoogle() async {
    try {
      if (!_googleInitialized) {
        await GoogleSignIn.instance.initialize(
          serverClientId:
              '65208404179-emei2djpppgpuscmscsc7h8duu4h57g7.apps.googleusercontent.com',
        );
        _googleInitialized = true;
      }
      final googleUser = await GoogleSignIn.instance.authenticate();
      final googleAuth = googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );
      final userCredential = await FirebaseAuth.instance.signInWithCredential(
        credential,
      );

      final firebaseUser = userCredential.user;
      if (firebaseUser == null) return null;

      var myUser = await getUserFromFireStore(firebaseUser.uid);
      if (myUser == null) {
        myUser = MyUser(
          id: firebaseUser.uid,
          name: firebaseUser.displayName ?? '',
          email: firebaseUser.email ?? '',
        );
        await addUserInFireStore(myUser);
      }
      return myUser;
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        return null;
      }
      rethrow;
    }
  }

  static Future<void> signOut() async {
    await GoogleSignIn.instance.signOut();
    await FirebaseAuth.instance.signOut();
  }
}