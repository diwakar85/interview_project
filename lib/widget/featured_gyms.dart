import 'package:flutter/material.dart';
import 'package:interview/model/home_models.dart';


class FeaturedGyms extends StatelessWidget {
  final List<GymModel> gyms; // Type-safe explicit mapping
  const FeaturedGyms({super.key, required this.gyms});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Featured Gyms", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        SizedBox(
          height: 140,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: gyms.length,
            physics: const BouncingScrollPhysics(),
            itemBuilder: (context, index) => Container(
              width: 180, margin: const EdgeInsets.only(right: 14),
              decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Container(height: 70, width: double.infinity, decoration: BoxDecoration(color: Colors.grey[800], borderRadius: BorderRadius.circular(8)), child: const Center(child: Icon(Icons.fitness_center, color: Colors.white54))),
                  const SizedBox(height: 8),
                  Text(gyms[index].name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold), maxLines: 1, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 4),
                  Text("⭐ ${gyms[index].rating} - ${gyms[index].distance}", style: const TextStyle(color: Colors.grey, fontSize: 11)),
                ]),
              ),
            ),
          ),
        ),
      ],
    );
  }
}