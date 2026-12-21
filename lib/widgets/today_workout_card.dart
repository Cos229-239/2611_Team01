import 'package:flutter/material.dart';

class TodayWorkoutCard extends StatelessWidget {
  const TodayWorkoutCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      // stretches to the whole width of the phones pixels
      decoration: BoxDecoration(
        color: Colors.blueGrey,
        borderRadius: BorderRadius.circular(17),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Today's Workout",
            style: TextStyle(fontSize: 23, fontWeight: FontWeight.w300),
          ),
          const SizedBox(height: 10),
          const Text(
            "Push Day",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const Text(
            "Chest, Shoulder & Triceps",
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.normal),
          ),
          Row(
            children: [
              Icon(Icons.fitness_center, size: 18),
              SizedBox(width: 6),
              Text('6 exercises'),
              SizedBox(width: 15),
              Icon(Icons.access_time, size: 18),
              SizedBox(width: 6),
              Text('45 min'),
            ],
          ),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.blueGrey,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                debugPrint("Workout Started");
              },

              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.play_arrow),
                  SizedBox(width: 8),
                  const Text('Start Workout'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
