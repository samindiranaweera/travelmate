# TravelMate

Travel & Tourism Mobile Application

TravelMate is a Flutter-based mobile application developed to help users discover, save, and manage travel destinations in a simple and organized manner. The application allows users to store destination details such as location, description, and personal ratings, making travel planning easier and more efficient.


# Project Overview

TravelMate was developed as an individual coursework project under the Travel and Tourism category. The application focuses on usability, secure user authentication, offline access, and real-time data synchronization using Firebase.


# Features

1.User registration and login using Firebase Authentication
2.Add new travel destinations
3.View a list of saved destinations
4.View detailed destination information
5.Update destination details
6.Delete destinations
7.SnackBar notifications
8.Manual refresh option to synchronize data
9.Offline data access with automatic cloud synchronization

# Screens Included

1.Login Screen
2.Register Screen
3.Destination List Screen
4.Add Destination Screen
5.Destination Detail Screen
6.Edit Destination Screen
7.About Screen
8.Account Screen

# Technology Stack

Flutter
Dart
Firebase Authentication
Firebase Cloud Firestore
Provider state management

# Database Structure

The application uses Firebase Cloud Firestore as a NoSQL database.

    Collection name: destinations

    Each destination document contains:

        placeName
        location
        description
        rating
        createdAt
        userId

Each destination is linked to an authenticated user using the Firebase user ID.


# Offline Support

Firestore offline persistence allows users to view previously loaded destinations and add new destinations even without an internet connection. Once connectivity is restored, data is automatically synchronized with the cloud database.


# Installation and Setup

1.Clone the repository
        "git clone https://github.com/your-username/travelmate.git"

2.Open the project in Android Studio

3.Run the following commands
    flutter pub get
    flutter run


# Testing

Login and registration tested successfully
CRUD operations tested using Firebase Firestore
User feedback messages verified
Release APK tested on Android emulator

# Deliverables

Source code uploaded to GitHub
Release APK generated
Demonstration video prepared
Technical documentation completed

# Future Enhancements

Google Maps integration
Image uploads for destinations
Travel reminders and notifications
Destination sharing functionality

# Author
R.A. Samindi Imeshka Anjalee Ranaweera (E113956)

