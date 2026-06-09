import 'package:flutter/material.dart';

class HeaderSection extends StatelessWidget {
  final String name;
  final String location;
  const HeaderSection({super.key, required this.name, required this.location});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Good Morning, $name!", style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.location_on, color: Colors.cyan, size: 14),
                const SizedBox(width: 4),
                Text(location, style: const TextStyle(color: Colors.white54, fontSize: 13)),
              ],
            ),
          ],
        ),
        const Icon(Icons.notifications_none_outlined, color: Colors.white, size: 28),
      ],
    );
  }
}