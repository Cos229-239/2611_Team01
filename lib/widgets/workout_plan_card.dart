import 'package:flutter/material.dart';
import 'package:rep_watcher/models/workout_plan_model.dart';

class WorkoutPlanCard extends StatelessWidget {
  const WorkoutPlanCard({super.key, required this.workoutPlan});

  final WorkoutPlanModel workoutPlan;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.blueGrey,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            workoutPlan.name,
            style: TextStyle(fontSize: 18,
                fontWeight: FontWeight.bold
            ),
          ),
          SizedBox(height: 10),
          Text(workoutPlan.description),
          SizedBox(height: 10),
          const Divider(thickness: 2, color: Colors.indigo,),
          SizedBox(height: 10),
          Text('${workoutPlan.exercises.length} exercises'),

        ],
      ),
    );
  }
}
