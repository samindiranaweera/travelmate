import 'package:flutter/material.dart';
import '../../../services/firestore_service.dart';
import '../models/destination_model.dart';

// manage destination data and state
class DestinationProvider extends ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();

  // local lost of destination
  List<Destination> _destinations = [];
  List<Destination> get destinations => _destinations;

  void listenToDestinations(String userId) {
    _firestoreService.getDestinations(userId).listen((data) {
      _destinations = data;
      notifyListeners();
    });
  }
  // add new destination
  Future<void> addDestination(Destination destination) async {
    await _firestoreService.addDestination(destination);
  }

  // update destination locally and and in firestore
  Future<void> updateDestination(Destination updated) async {
    final index =
    _destinations.indexWhere((d) => d.id == updated.id);
    if (index != -1) {
      _destinations[index] = updated;
      notifyListeners();
    }

    // Update Firestore
    await _firestoreService.updateDestination(updated);
  }

  // delete destination
  Future<void> deleteDestination(String id) async {
    _destinations.removeWhere((d) => d.id == id);
    notifyListeners();
    await _firestoreService.deleteDestination(id);
  }
}
