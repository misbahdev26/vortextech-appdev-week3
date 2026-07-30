# Live API Integration App - Week 3

A Flutter application built to demonstrate asynchronous programming, HTTP network requests, and JSON data parsing. This project was developed as part of the App Development Internship track at Vertex Software House.

## 📱 Project Objective
The goal of this application is to fetch and display real, live data from a public API. It showcases how to handle real-world data in a mobile app, manage loading states, and implement robust error handling.

## ✨ Features
* **Live Data Fetching:** Utilizes the `http` package to retrieve data from the JSONPlaceholder public API.
* **JSON Parsing:** Converts raw network responses into functional Dart objects using `dart:convert`.
* **State Management:** Dynamically updates the UI based on loading, success, or error states.
* **Error Handling:** Displays clear, user-friendly error messages if the server request fails or if there is no internet connection, complete with a "Try Again" recovery button.
* **Refresh Mechanisms:** Supports both a manual AppBar refresh button and a swipe-down `RefreshIndicator`.
* **Clean UI:** Renders the fetched data in an organized, scrollable `ListView` utilizing `Card` widgets.

## 🛠️ Tech Stack
* **Framework:** Flutter
* **Language:** Dart
* **Key Packages:** `http: ^1.2.0`

