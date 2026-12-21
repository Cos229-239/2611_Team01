import 'package:flutter/material.dart';


class AddExerciseCard extends StatelessWidget {
  const AddExerciseCard({super.key,required this.onTap});
final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(17),
      onTap: onTap,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.blueGrey, width: 1.5),
          borderRadius: BorderRadius.circular(17),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircleAvatar(
              radius: 24,
              backgroundColor: Colors.blueGrey,
              child: Icon(Icons.add, color: Colors.black, size: 28),
            ),
            SizedBox(height: 18),
            Text(
              'Add Exercise',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 18),
            Text('Add an exercise to your workout'),
          ],
        ),
      ),
    );
  }
}
