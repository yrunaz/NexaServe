import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/service_model.dart';

class FirestoreService {
  final CollectionReference _servicesCollection = FirebaseFirestore.instance
      .collection('services');

  // CREATE: Add a new service
  Future<void> addService(
    String title,
    String description,
    String iconKey,
  ) async {
    await _servicesCollection.add({
      'title': title.trim(),
      'description': description.trim(),
      'iconKey': iconKey,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  // READ: Get live stream of all services
  Stream<List<ServiceModel>> getServicesStream() {
    return _servicesCollection
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((doc) {
            return ServiceModel.fromMap(
              doc.id,
              doc.data() as Map<String, dynamic>,
            );
          }).toList();
        });
  }

  // UPDATE: Edit an existing service
  Future<void> updateService(
    String id,
    String title,
    String description,
    String iconKey,
  ) async {
    await _servicesCollection.doc(id).update({
      'title': title.trim(),
      'description': description.trim(),
      'iconKey': iconKey,
    });
  }

  // DELETE: Remove a service
  Future<void> deleteService(String id) async {
    await _servicesCollection.doc(id).delete();
  }
}
