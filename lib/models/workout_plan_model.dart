import 'package:rep_watcher/models/exercise_model.dart';

class WorkoutPlanModel {
  const WorkoutPlanModel({
    required this.name,
    required this.description,
    required this.exercises,
  });

  final String name;
  final String description;
  final List<ExerciseModel> exercises;
}
