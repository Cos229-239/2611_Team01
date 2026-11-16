import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget{
  const HomeScreen({super.key});



  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: SafeArea(
        child:SingleChildScrollView(
          child: Column(
            children: [
              Text('Welcome to RepWatcher'),
              Text("Today's Workout"),
              Text('Weekly Statistics'),
              Text('Weekly Activity'),
              Text('Upcoming Workouts'),
            ],
          ),
        ),
      ),
    );
  }
}