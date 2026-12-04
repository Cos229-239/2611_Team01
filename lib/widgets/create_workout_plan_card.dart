
import 'package:flutter/material.dart';


class CreateWorkoutPlanCard  extends StatelessWidget {
  const CreateWorkoutPlanCard({super.key, required this.onTap});
 final VoidCallback onTap;

  @override
  Widget build(BuildContext context){
    return InkWell(
      borderRadius: BorderRadius.circular(17),
     onTap: onTap,
     child :Container(
   width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(
        color: Colors.blueGrey,
        width: 1.5,
        ),
        borderRadius: BorderRadius.circular(17),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [

          const CircleAvatar(
            radius: 24,
            backgroundColor: Colors.blueGrey,
            child: Icon(
              Icons.add,
              color: Colors.black,
              size: 28,
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Create Workout Plan',
            style: TextStyle(
              fontSize: 18,
              fontWeight:FontWeight.bold,
            ),
          ),
         const SizedBox(height: 5),
          const Text(
              'Build a personalized workout routine'
          ),

        ],


      )

    )
    );
  }
}