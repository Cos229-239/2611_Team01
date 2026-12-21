import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:rep_watcher/models/exercise_model.dart';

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
                // keyboardType: TextInputType.Text,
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
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      controller: setsController,
                      keyboardType: TextInputType.number,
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
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      controller: repsController,
                      keyboardType: TextInputType.number,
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
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                controller: restTimerController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Rest Time (Seconds)',
                  hintText: '60 sec',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 50,
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueGrey,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: saveExercise,

                  child: const Text('Save Exercise'),
                ),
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
    setsController.dispose();
    repsController.dispose();
    restTimerController.dispose();
    super.dispose();
  }

  void saveExercise() {
    String name = nameController.text.trim();
    int? sets = int.tryParse(setsController.text.trim());
    int? reps = int.tryParse(repsController.text.trim());
    int? rest = int.tryParse(restTimerController.text.trim());

    if (name.isEmpty) {
      debugPrint('You need to enter a name for your workout');
      return;
    } else if (sets == null || sets <= 0) {
      debugPrint('Please enter a valid number of sets');
      return;
    } else if (reps == null || reps <= 0) {
      debugPrint('Please enter a valid number of reps');
      return;
    }
    else if (rest == null) {
      rest = 0;
    }
    ExerciseModel exercise = ExerciseModel(
      name: name,
      sets: sets,
      reps: reps,
      restSeconds: rest,
    );
    Navigator.pop(context,exercise);
  }
}
