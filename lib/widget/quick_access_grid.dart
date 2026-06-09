import 'package:flutter/material.dart';

class QuickAccessGrid extends StatelessWidget {
  const QuickAccessGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final services = [
      {"title": "Nutrition", "icon": Icons.restaurant, "color": Colors.green},
      {"title": "Doctor Appt", "icon": Icons.medical_services, "color": Colors.red},
      {"title": "Cycles", "icon": Icons.pedal_bike, "color": Colors.orange},
      {"title": "Challenges", "icon": Icons.emoji_events, "color": Colors.purple},
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Quick Access Services", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: services.map((s) => Column(children: [
            CircleAvatar(
              radius: 26, 
              backgroundColor: (s['color'] as Color).withOpacity(0.15), 
              child: Icon(s['icon'] as IconData, color: s['color'] as Color)
            ),
            const SizedBox(height: 6),
            Text(s['title'] as String, style: const TextStyle(color: Colors.white70, fontSize: 12)),
          ])).toList(),
        ),
      ],
    );
  }
}