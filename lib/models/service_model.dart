import 'package:flutter/material.dart';

class ServiceModel {
  final String id;
  final String title;
  final String description;
  final String iconKey;

  ServiceModel({
    required this.id,
    required this.title,
    required this.description,
    required this.iconKey,
  });

  // Convert Firestore document into a ServiceModel object
  factory ServiceModel.fromMap(String id, Map<String, dynamic> data) {
    return ServiceModel(
      id: id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      iconKey: data['iconKey'] ?? 'build',
    );
  }

  // Convert ServiceModel object into a Map to save in Firestore
  Map<String, dynamic> toMap() {
    return {'title': title, 'description': description, 'iconKey': iconKey};
  }

  // Curated list of icons users can pick from
  static const Map<String, IconData> availableIcons = {
    'build': Icons.build_rounded,
    'cleaning': Icons.cleaning_services_rounded,
    'delivery': Icons.local_shipping_rounded,
    'support': Icons.support_agent_rounded,
    'electrical': Icons.electrical_services_rounded,
    'design': Icons.design_services_rounded,
    'security': Icons.security_rounded,
    'health': Icons.medical_services_rounded,
  };

  static IconData getIconData(String key) {
    return availableIcons[key] ?? Icons.build_rounded;
  }
}
