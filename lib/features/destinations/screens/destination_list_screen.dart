import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/destination_model.dart';
import '../providers/destination_provider.dart';
import '../widgets/destination_card.dart';

import 'add_destination_screen.dart';
import 'destination_detail_screen.dart';
import 'about_screen.dart';
import 'account_screen.dart';

// displays all destinations added by the user
class DestinationListScreen extends StatefulWidget {
  final String userId;

  const DestinationListScreen({
    super.key,
    required this.userId,
  });

  @override
  State<DestinationListScreen> createState() => _DestinationListScreenState();
}

class _DestinationListScreenState extends State<DestinationListScreen> {
  @override
  void initState() {
    super.initState();

    // listen to firestore destination data
    Provider.of<DestinationProvider>(context, listen: false)
        .listenToDestinations(widget.userId);
  }
// manually refresh destination list
  void _refresh() {
    Provider.of<DestinationProvider>(context, listen: false)
        .listenToDestinations(widget.userId);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Destinations refreshed')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DestinationProvider>(context);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.refresh),
          onPressed: _refresh,
        ),
        title: const Text('My Destinations'),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AboutScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.account_circle),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AccountScreen()),
              );
            },
          ),
        ],
      ),

      // show empty message or destination list
      body: provider.destinations.isEmpty
          ? const Center(child: Text('No destinations added'))
          : ListView.builder(
        itemCount: provider.destinations.length,
        itemBuilder: (context, index) {
          final Destination destination =
          provider.destinations[index];

          return DestinationCard(
            destination: destination,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DestinationDetailScreen(
                    destination: destination,
                  ),
                ),
              ).then((result) {

                // show message after delete
                if (result == 'deleted') {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content:
                      Text('Destination deleted successfully'),
                    ),
                  );
                }
              });
            },
          );
        },
      ),

      // button to add new destination
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  AddDestinationScreen(userId: widget.userId),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
