import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About TravelMate')),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Text(
          'TravelMate is a travel planning mobile application designed '
              'to help users discover, save, and manage travel destinations with ease.\n\n'
              'The application allows travelers to store important destination '
              'details such as location, descriptions, and personal ratings, making '
              'it easier to plan trips and remember favorite places.\n\n'
              'TravelMate supports offline access, enabling users to view and add '
              'destinations even without an internet connection. Once connectivity '
              'is restored, all data is automatically synchronized with the cloud.\n\n'
        ),
      ),
    );
  }
}
