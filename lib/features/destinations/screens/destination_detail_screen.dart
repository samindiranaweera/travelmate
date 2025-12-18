import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/destination_model.dart';
import '../providers/destination_provider.dart';
import 'edit_destination_screen.dart';

class DestinationDetailScreen extends StatelessWidget {
  final Destination destination;

  const DestinationDetailScreen({
    super.key,
    required this.destination,
  });

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DestinationProvider>(context, listen: false);

    Future<void> _deleteDestination() async {
      await provider.deleteDestination(destination.id);

      if (!context.mounted) return;

      // return result to previous screen
      Navigator.pop(context, 'deleted');
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(destination.placeName),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      EditDestinationScreen(destination: destination),
                ),
              ).then((updated) {
                if (updated == true && context.mounted) {
                  Navigator.pop(context);
                }
              });
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: _deleteDestination,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              destination.location,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(destination.description),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.star, color: Colors.orange),
                const SizedBox(width: 4),
                Text(destination.rating.toStringAsFixed(1)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
