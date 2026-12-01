import 'package:flutter/material.dart';
import 'package:rep_watcher/widgets/create_workout_plan_card.dart';
import 'create_workout_plan_screen.dart';
class WorkoutPlanScreen extends StatelessWidget {
  const WorkoutPlanScreen({super.key});


  void createWorkoutPlan(BuildContext context){

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const CreateWorkoutPlanScreen(),
      ),
    );
    //debugPrint('Opening workout creation screen');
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

                IconButton(               //header button
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.blueGrey,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: (){

                    createWorkoutPlan(context);

                    },

                  icon: const Icon(Icons.add),
                ),
              ],
            ),
            const SizedBox(height: 24),
             CreateWorkoutPlanCard(onTap: (){
               createWorkoutPlan(context);
             }
             ),
          ],
        ),
      ),
    );
  }
}
