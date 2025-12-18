import 'package:cloud_firestore/cloud_firestore.dart';
import '../features/destinations/models/destination_model.dart';

class FirestoreService {
  final CollectionReference _destinationRef =
  FirebaseFirestore.instance.collection('destinations');

  Future<void> addDestination(Destination destination) async {
    await _destinationRef.add(destination.toMap());
  }

  Stream<List<Destination>> getDestinations(String userId) {
    return _destinationRef
        .where('userId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => Destination.fromMap(
        doc.id,
        doc.data() as Map<String, dynamic>,
      ))
          .toList();
    });
  }

  Future<void> updateDestination(Destination destination) async {
    await _destinationRef.doc(destination.id).update(destination.toMap());
  }

  Future<void> deleteDestination(String id) async {
    await _destinationRef.doc(id).delete();
  }
}
