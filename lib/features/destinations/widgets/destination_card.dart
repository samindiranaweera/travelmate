import 'package:flutter/material.dart';
import '../models/destination_model.dart';

class DestinationCard extends StatelessWidget {
  final Destination destination;
  final VoidCallback onTap;

  const DestinationCard({
    super.key,
    required this.destination,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        onTap: onTap,
        leading: const Icon(Icons.location_on),
        title: Text(destination.placeName),
        subtitle: Text(destination.location),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}
