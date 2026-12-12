import 'package:flutter/material.dart';
import 'package:rep_watcher/widgets/create_workout_plan_card.dart';
import 'package:rep_watcher/screens/create_workout_plan_screen.dart';
import 'package:rep_watcher/models/workout_plan_model.dart';
import 'package:rep_watcher/widgets/workout_plan_card.dart';

class WorkoutPlanScreen extends StatefulWidget {
  const WorkoutPlanScreen({super.key});

  @override
  State<WorkoutPlanScreen> createState() => _WorkoutPlanScreen();
}

class _WorkoutPlanScreen extends State<WorkoutPlanScreen> {
  final List<WorkoutPlanModel> workoutPlans = [];

  Future<void> addWorkoutPlan(BuildContext context) async {
    final WorkoutPlanModel? workoutPlan =
        await Navigator.push<WorkoutPlanModel>(
          context,
          MaterialPageRoute(
            builder: (context) => const CreateWorkoutPlanScreen(),
          ),
        );
    if (!mounted) return;
    if (workoutPlan != null) {
      setState(() {
        workoutPlans.add(workoutPlan);
      });
      debugPrint('Workout plan has been saved');
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Workout Plans',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Create and manage your workout routines',
                        style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                ),

                IconButton(
                  //header button
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.blueGrey,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.all(12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    addWorkoutPlan(context);
                  },

                  icon: const Icon(Icons.add),
                ),
              ],
            ),
            const SizedBox(height: 24),
            CreateWorkoutPlanCard(
              onTap: () {
                addWorkoutPlan(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
