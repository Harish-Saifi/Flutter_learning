import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:to_do_app/bloc/todo_bloc.dart';

class AddTask1 extends StatelessWidget {
   AddTask1({super.key});
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descpController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text("Add Task"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Title"),
            TextField(
              enabled: true,
              controller: titleController,
            ),
            SizedBox(height: 30,),
            Text("Description"),
            TextField(
              controller: descpController,
            ),
            SizedBox(height: 100,),
            ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.all(10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)
                  )
                ),
                onPressed: (){
                context.read<TodoBloc>().add(AddTaskEvent(titleController.text.trim(), descpController.text.trim()));
                Navigator.pop(context);
            }, child: Text("Submit")),
          ],
        ),
      ),
    );
  }
}
