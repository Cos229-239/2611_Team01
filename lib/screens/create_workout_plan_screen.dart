import 'package:flutter/material.dart';

import '../widgets/add_exercise_card.dart';
import 'package:rep_watcher/screens/add_exercise_screen.dart';
import 'package:rep_watcher/models/exercise_model.dart';
import 'package:rep_watcher/widgets/exercise_card.dart';
import 'package:rep_watcher/models/workout_plan_model.dart';

class CreateWorkoutPlanScreen extends StatefulWidget {
  const CreateWorkoutPlanScreen({super.key, this.existingWorkoutPlan});
  final WorkoutPlanModel? existingWorkoutPlan;  // this screen opens from creating a workout or by editing because of the optional null parameter

  @override
  State<CreateWorkoutPlanScreen> createState() => _CreateWorkoutPlanScreen();
}

class _CreateWorkoutPlanScreen extends State<CreateWorkoutPlanScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final List<ExerciseModel> exercises = [];

@override
void initState(){
  super.initState();
  final existingPlan = widget.existingWorkoutPlan;

  if(existingPlan != null){
    nameController.text = existingPlan.name;
    descriptionController.text = existingPlan.description;
    exercises.addAll(existingPlan.exercises);
  }
}
  Future<bool> confirmExit(BuildContext context) async {
    debugPrint('confirmExit method called');
    final bool? shouldLeave = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Exit Workout '),
          content: const Text(
            'You have unsaved changes. Leaving this screen will discard your workout plans.\n Are you sure you want to leave?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, true);

              },
              child: Text('Yes'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);

              },
              child: Text('No'),
            ),
          ],
        );
      },
    );
    bool exit = shouldLeave ?? false;
    return exit;
  }

  Future<void> addExercise(BuildContext context) async {
    final ExerciseModel? exercise = await Navigator.push<ExerciseModel>(
      context,
      MaterialPageRoute(builder: (context) => const AddExerciseScreen()),
    );
    if (!mounted) return;

    if (exercise != null) {
      setState(() {
        exercises.add(exercise);
      });

      debugPrint('Total exercise: ${exercises.length}');
      debugPrint('Exercise added: ${exercise.name}');
    }
  }

  void saveWorkoutPlan() {

    String name = nameController.text.trim();
    String description = descriptionController.text.trim();

    if (name.isEmpty) {
      return;
    } else if (exercises.isEmpty) {
      return;
    }
    WorkoutPlanModel workoutPlan = WorkoutPlanModel(
      name: name,
      description: description,
      exercises: List.of(exercises),
    );
    Navigator.pop(context, workoutPlan); //pop ex
  }

  void deleteExercise(int index ){

  if(index >= 0 && index < exercises.length){
    setState(() {
      exercises.removeAt(index);
        });

  }


  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {

        if( didPop == true) return;
        debugPrint('Back button pressed');
        bool shouldExit = await confirmExit(context);
        if(!mounted) return;
        if(shouldExit == true){
          Navigator.pop(context);
        }

      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(title: Text('Create Workout Plan ')),
        body: SafeArea(
          child: SingleChildScrollView(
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
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      // const Text(' 0 exercises'),
                      Text('${exercises.length} exercises'),
                    ],
                  ),
                  SizedBox(height: 15),

                  AddExerciseCard(
                    onTap: () {
                      debugPrint('Card Tapped');
                      addExercise(context);
                    },
                  ),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: exercises.length,
                    itemBuilder: (context, index) {
                      return ExerciseCard(exercise: exercises[index],onDelete:(){deleteExercise(index);});
                    },
                  ),
                  SizedBox(height: 18),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueGrey,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: saveWorkoutPlan,

                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.save),
                          SizedBox(width: 8),
                          const Text('Save Workout Plan'),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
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
