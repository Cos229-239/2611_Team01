import 'package:flutter/material.dart';

import '../widgets/exercise_card.dart';

import 'package:rep_watcher/screens/add_exercise_screen.dart';
import 'package:rep_watcher/models/exercise.dart';

class CreateWorkoutPlanScreen extends StatefulWidget {
  const CreateWorkoutPlanScreen({super.key});

  @override
  State<CreateWorkoutPlanScreen> createState() => _CreateWorkoutPlanScreen();
}

class _CreateWorkoutPlanScreen extends State<CreateWorkoutPlanScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final List<Exercise> exercises = [];

  Future<void> addExercise(BuildContext context) async {
    final Exercise? exercise = await Navigator.push<Exercise>(
      context,
      MaterialPageRoute(builder: (context) => const AddExerciseScreen()),
    );

    if (exercise != null) {
      exercises.add(exercise);
      debugPrint('Total exercise: ${exercises.length}');
      debugPrint('Exercise added: ${exercise.name}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text('Create Workout Plan ')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Workout Detail',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: 'Workout Name',
                  hintText: 'e.g. PushDay',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: descriptionController,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: 'Description',
                  hintText: 'Describe your workout routine...',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),
              SizedBox(height: 20),
              const Divider(thickness: 2, color: Colors.indigo),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Exercises',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const Text(' 0 exercises'),
                ],
              ),
              SizedBox(height: 15),

              AddExerciseCard(
                onTap: () {
                  debugPrint('Card Tapped');
                  addExercise(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    descriptionController.dispose();
    super.dispose();
  }
}
