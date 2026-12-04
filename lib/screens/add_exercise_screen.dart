import 'package:flutter/material.dart';
import 'package:rep_watcher/widgets/exercise_card.dart';

class AddExerciseScreen extends StatefulWidget {
  const AddExerciseScreen({super.key});

  @override
  State<AddExerciseScreen> createState() => _AddExerciseScreen();
}

class _AddExerciseScreen extends State<AddExerciseScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController setsController = TextEditingController();
  final TextEditingController repsController = TextEditingController();
  final TextEditingController restTimerController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text('Add Exercise')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Exercise Detail',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: 'Exercise Name',
                  hintText: 'e.g. Bench Press ',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Expanded(
                    child: TextField(
                      controller: setsController,
                      decoration: InputDecoration(
                        labelText: 'Sets',
                        hintText: 'e.g. 3',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),

                  SizedBox(width: 15),

                  Expanded(
                    child: TextField(
                      controller: repsController,
                      decoration: InputDecoration(
                        labelText: 'Reps',
                        hintText: 'e.g. 8',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 15),
              TextField(
                controller: restTimerController,
                decoration: InputDecoration(
                  labelText: 'Rest Time (Seconds)',
                  hintText: '60 sec',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
