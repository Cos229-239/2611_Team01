import 'package:flutter/material.dart';
import 'package:rep_watcher/models/workout_plan_model.dart';

class WorkoutPlanCard extends StatelessWidget {
  const WorkoutPlanCard({
    super.key,
    required this.workoutPlan,
    required this.onTap,
     required this.onDelete,
     required this.onEdit

  });

  final VoidCallback onTap;
  final WorkoutPlanModel workoutPlan;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(top: 12),
        decoration: BoxDecoration(
          color: Colors.blueGrey,
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    workoutPlan.name,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),


                ),
                PopupMenuButton<String>(
                  icon: const Icon(Icons.more_vert),
                  itemBuilder: (context) => [
                    const PopupMenuItem(
                        value: 'edit',
                        child: Text('Edit'),
                    ),
                    const PopupMenuItem(
                      value: 'delete',
                      child: Text('Delete'),
                    ),
                  ],
                  onSelected: (value){
                    if(value == 'edit'){
                      onEdit();
                    }
                    else if(value == 'delete'){
                     onDelete();
                   }
                  },
                ),
              ],
            ),

            SizedBox(height: 6),
            Text(
              workoutPlan.description,
              style: TextStyle(color: Colors.white),
            ),
            SizedBox(height: 6),
            const Divider(thickness: 2, color: Colors.indigo),
            SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${workoutPlan.exercises.length} exercises',
                  style: TextStyle(color: Colors.white),
                ),
                TextButton.icon(
                  onPressed: onTap,
                  icon: const Icon(Icons.chevron_right),
                  label: Text(
                    workoutPlan.exercises.length == 1
                        ? 'View Exercise'
                        : 'View Exercises',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
