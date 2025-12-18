import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/destination_model.dart';
import '../providers/destination_provider.dart';

class AddDestinationScreen extends StatefulWidget {
  final String userId;

  const AddDestinationScreen({super.key, required this.userId});

  @override
  State<AddDestinationScreen> createState() => _AddDestinationScreenState();
}

class _AddDestinationScreenState extends State<AddDestinationScreen> {
  final _placeController = TextEditingController();
  final _locationController = TextEditingController();
  final _descriptionController = TextEditingController();
  double _rating = 3.0;

  Future<void> _save() async {
    final destination = Destination(
      id: '',
      placeName: _placeController.text,
      location: _locationController.text,
      description: _descriptionController.text,
      rating: _rating,
      createdAt: DateTime.now(),
      userId: widget.userId,
    );

    await Provider.of<DestinationProvider>(context, listen: false)
        .addDestination(destination);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Destination added successfully')),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Destination')),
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
            ElevatedButton(onPressed: _save, child: const Text('Save')),
          ],
        ),
      ),
    );
  }
}
