import 'package:flutter/material.dart';
import 'package:rep_watcher/models/exercise_model.dart';


class ExerciseCard extends StatelessWidget {
  const ExerciseCard({super.key, required this.exercise});
  final ExerciseModel exercise;


  @override
  Widget build(BuildContext context)
  {

    return Padding(
        padding: const EdgeInsets.all(20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.fitness_center, size: 18),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(exercise.name),
                SizedBox(height: 10),

                Text('${exercise.sets} sets x '
                    '${exercise.reps} reps \n'
                    '${exercise.restSeconds} seconds rest'),
              ],
            ),
          )
        ],

      ),

    );

  }

}