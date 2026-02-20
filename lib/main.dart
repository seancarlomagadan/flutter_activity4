import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const InfoPage(),
    );
  }
}

class InfoPage extends StatefulWidget {
  const InfoPage({super.key});

  @override
  State<InfoPage> createState() => _InfoPageState();
}

class _InfoPageState extends State<InfoPage> {
  // Student Info Variables
  final String appTitle = "Basic Information App";
  final String studentName = "Sean Carlo Magadan";
  final String program = "BS in Information Technology";
  final int yearLevel = 3;
  final String profilePicUrl =
      "https://i.pinimg.com/736x/b7/56/57/b7565762f3f71f65462cff6778a92510.jpg"; // Fixed URL

  bool showInfo = true; // Initially show info

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 70, 57, 247),
      appBar: AppBar(
        title: Text(appTitle),
        backgroundColor: const Color.fromARGB(255, 111, 121, 255),
      ),
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(20),
          width: 320,
          decoration: BoxDecoration(
            // Blue gradient background
            gradient: const LinearGradient(
              colors: [
                Color(0xFF87CEEB), // Sky Blue
                Color(0xFF00008B), // Dark Blue
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(15),
            boxShadow: const [
              BoxShadow(
                color: Colors.black54,
                blurRadius: 10,
                offset: Offset(3, 3),
              )
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Profile Picture
              CircleAvatar(
                radius: 60,
                backgroundImage: NetworkImage(profilePicUrl),
              ),
              const SizedBox(height: 20),

              // Show / Hide Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent, // Button color
                    ),
                    onPressed: () {
                      setState(() {
                        showInfo = true;
                      });
                    },
                    child: const Text("Show Info"),
                  ),
                  const SizedBox(width: 20),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                    ),
                    onPressed: () {
                      setState(() {
                        showInfo = false;
                      });
                    },
                    child: const Text("Hide Info"),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Student Info (conditionally displayed)
              if (showInfo)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Student Name: $studentName',
                      style: const TextStyle(
                          fontSize: 15, color: Colors.white),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Program: $program',
                      style: const TextStyle(
                          fontSize: 15, color: Colors.white),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Year Level: $yearLevel',
                      style: const TextStyle(
                          fontSize: 15, color: Colors.white),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
