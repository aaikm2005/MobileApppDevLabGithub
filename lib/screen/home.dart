import "package:flutter/material.dart";

import '../components/mood_selector.dart';
import '../components/block.dart';

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  final bool isDarkMode;
  final void Function() onToggleTheme;

  void doSomething() {
    print('button sua kena tekan');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {
            doSomething();
          },
        ),
        backgroundColor: const Color.fromARGB(255, 122, 166, 202),
        title: const Text(
          'Profile',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: Icon(isDarkMode ? Icons.dark_mode : Icons.light_mode),
            onPressed: onToggleTheme,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 10),
              ClipOval(
                child: Image.asset(
                  'assets/images/skincare-homepage-photo.jpg',
                  width: 200,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "Angel Juliana",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(65, 13, 66, 110),
                  borderRadius: BorderRadius.circular(88.888),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.school,
                      size: 17,
                      color: Color.fromARGB(255, 255, 255, 255),
                    ),
                    SizedBox(width: 6),
                    Text(
                      "Student",
                      style: TextStyle(
                        fontSize: 17,
                        color: Color.fromARGB(255, 255, 255, 255),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    block(
                      "some title",
                      image: "assets/images/skincare-homepage-photo.jpg",
                      colour: Color.fromARGB(255, 223, 96, 96),
                    ),
                    block(
                      "title lagi",
                      image: "assets/images/skincare-homepage-photo.jpg",
                      colour: Color.fromARGB(255, 206, 118, 118),
                    ),
                    block(
                      "title lagi sekali",
                      image: "assets/images/skincare-homepage-photo.jpg",
                      colour: Color.fromARGB(255, 211, 147, 147),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: MoodSelector(),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
