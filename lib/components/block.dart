import "package:flutter/material.dart";

class block extends StatelessWidget {
  const block(
    this.title, {
    super.key,
    required this.image,
    required this.colour,
  });

  final String title;
  final String image;
  final Color colour;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Color.fromARGB(255, 209, 157, 157),
        borderRadius: BorderRadius.all(Radius.circular(14.0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            image,
            width: 50,
          ),
          const SizedBox(height: 10),
          Text(title),
          const SizedBox(height: 10),
          Text(image),
        ],
      ),
    );
  }
}
