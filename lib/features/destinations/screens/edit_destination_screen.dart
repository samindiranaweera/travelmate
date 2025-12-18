import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/destination_model.dart';
import '../providers/destination_provider.dart';

class EditDestinationScreen extends StatefulWidget {
  final Destination destination;

  const EditDestinationScreen({super.key, required this.destination});

  @override
  State<EditDestinationScreen> createState() => _EditDestinationScreenState();
}

class _EditDestinationScreenState extends State<EditDestinationScreen> {
  late TextEditingController _placeController;
  late TextEditingController _locationController;
  late TextEditingController _descriptionController;
  late double _rating;

  @override
  void initState() {
    super.initState();
    _placeController =
        TextEditingController(text: widget.destination.placeName);
    _locationController =
        TextEditingController(text: widget.destination.location);
    _descriptionController =
        TextEditingController(text: widget.destination.description);
    _rating = widget.destination.rating;
  }

  Future<void> _update() async {
    final updated = Destination(
      id: widget.destination.id,
      placeName: _placeController.text,
      location: _locationController.text,
      description: _descriptionController.text,
      rating: _rating,
      createdAt: widget.destination.createdAt,
      userId: widget.destination.userId,
    );

    await Provider.of<DestinationProvider>(context, listen: false)
        .updateDestination(updated);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Destination updated successfully')),
    );

    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Destination')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            TextField(
              controller: _placeController,
              decoration: const InputDecoration(labelText: 'Place Name'),
            ),
            TextField(
              controller: _locationController,
              decoration: const InputDecoration(labelText: 'Location'),
            ),
            TextField(
              controller: _descriptionController,
              decoration: const InputDecoration(labelText: 'Description'),
            ),
            const SizedBox(height: 12),
            Text('Rating: ${_rating.toStringAsFixed(1)}'),
            Slider(
              value: _rating,
              min: 1,
              max: 5,
              divisions: 40,
              label: _rating.toStringAsFixed(1),
              onChanged: (value) {
                setState(() {
                  _rating = double.parse(value.toStringAsFixed(1));
                });
              },
            ),
            ElevatedButton(onPressed: _update, child: const Text('Update')),
          ],
        ),
      ),
    );
  }
}
