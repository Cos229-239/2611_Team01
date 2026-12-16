import 'package:flutter/material.dart';
import 'package:rep_watcher/widgets/create_workout_plan_card.dart';
import 'package:rep_watcher/screens/create_workout_plan_screen.dart';
import 'package:rep_watcher/models/workout_plan_model.dart';
import 'package:rep_watcher/widgets/workout_plan_card.dart';
import 'package:rep_watcher/screens/workout_plan_detail_screen.dart';

class WorkoutPlanScreen extends StatefulWidget {
  const WorkoutPlanScreen({super.key});

  @override
  State<WorkoutPlanScreen> createState() => _WorkoutPlanScreen();
}

class _WorkoutPlanScreen extends State<WorkoutPlanScreen> {
  final List<WorkoutPlanModel> workoutPlans = [];


  Future<void> editWorkoutPlan(BuildContext context, int index) async {
    final WorkoutPlanModel? updatedPlan = await Navigator.push<WorkoutPlanModel>(
      context,
      MaterialPageRoute(builder: (context) =>  CreateWorkoutPlanScreen(existingWorkoutPlan: workoutPlans[index] )),
    );

    if(mounted){

      if(updatedPlan != null){
        setState(() {
          debugPrint('testing edit');
              workoutPlans[index] =  updatedPlan;
        });

      }

    }

  }

  Future<void> deleteWorkoutPlan(BuildContext context, int index) async {
    final bool? shouldDelete = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Delete Workout'),
          content: Text(
            'Are you sure you want to delete "${workoutPlans[index].name}?"',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: Text('Delete'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: Text('Cancel'),
            ),
          ],
        );
      },
    );
    if (!mounted) return;
    if (shouldDelete == true) {
      setState(() {
        workoutPlans.removeAt(index);
      });
    }
  }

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


                ],
              ),
              const SizedBox(height: 24),

              Expanded(
            child: ListView.builder(
                physics: NeverScrollableScrollPhysics(),
                itemCount: workoutPlans.length,
                itemBuilder: (context, index) {
                  return WorkoutPlanCard(
                    workoutPlan: workoutPlans[index],
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => WorkoutPlanDetailScreen(
                            workoutPlan: workoutPlans[index],
                          ),
                        ),
                      );
                    },
                    onEdit: () {
                      editWorkoutPlan(context, index);

                    },
                    onDelete: () {
                      deleteWorkoutPlan(context, index);
                    },
                  );
                },
              ),
              ),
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
