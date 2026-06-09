import 'package:flutter/material.dart';
import 'package:interview/model/home_models.dart';


class UpcomingSession extends StatelessWidget {
  final SessionModel session; // Type-safe explicit model
  const UpcomingSession({super.key, required this.session});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Upcoming Session", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: Colors.white.withOpacity(0.05), borderRadius: BorderRadius.circular(12)),
          child: Row(children: [
            const CircleAvatar(backgroundColor: Colors.cyan, child: Icon(Icons.calendar_today, color: Colors.white)),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(session.title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text("${session.date} | ${session.time}", style: const TextStyle(color: Colors.cyan, fontSize: 12)),
                Text(session.gym, style: const TextStyle(color: Colors.grey, fontSize: 11), maxLines: 1, overflow: TextOverflow.ellipsis),
              ]),
            )
          ]),
        )
      ],
    );
  }
}