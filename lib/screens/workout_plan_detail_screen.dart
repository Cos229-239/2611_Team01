import 'package:flutter/material.dart';
import 'package:rep_watcher/models/workout_plan_model.dart';
import 'package:rep_watcher/widgets/exercise_card.dart';

class WorkoutPlanDetailScreen extends StatefulWidget {
  const WorkoutPlanDetailScreen({super.key, required this.workoutPlan});

  final WorkoutPlanModel workoutPlan;

  @override
  State<WorkoutPlanDetailScreen> createState() => _WorkoutPlanDetailScreen();
}

class _WorkoutPlanDetailScreen extends State<WorkoutPlanDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.workoutPlan.name)),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.workoutPlan.description),
                const SizedBox(height: 20),
                const Text(
                  'Exercises',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 15),

                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: widget.workoutPlan.exercises.length,
                  itemBuilder: (context, index) {
                    return ExerciseCard(
                      exercise: widget.workoutPlan.exercises[index],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
