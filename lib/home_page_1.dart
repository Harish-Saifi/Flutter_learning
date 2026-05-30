import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:to_do_app/add_task_1.dart';
import 'package:to_do_app/bloc/todo_bloc.dart';
import 'package:to_do_app/models/to_do_model.dart';

class HomePage1 extends StatelessWidget {
  const HomePage1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Tasks"),
        backgroundColor: Colors.pink[50],
      ),
      body: BlocBuilder<TodoBloc,List<ToDoModel>>(builder: (context,state) => ListView.builder(
          itemCount: state.length,
          itemBuilder: (context,index)=> Column(
            children: [
              SizedBox(height: 10,),
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: ListTile(
                 tileColor: Colors.deepPurple[50],
                 leading: Text(state[index].title),
                 title: Text(state[index].description),
                 trailing: Text(state[index].createdAt.year.toString()),
                      ),
              ),
              Row(
                children: [
                  Spacer(),
                  GestureDetector(
                      onTap: (){
                        context.read<TodoBloc>().add(DeleteTaskEvent(index));
                      },
                      child: Icon(Icons.delete_forever,color: Colors.grey,size: 25,))
                ],
              ),
            ],
          ))),
      floatingActionButton: FloatingActionButton(
        onPressed: (){
          Navigator.push(context,MaterialPageRoute(builder: (context)=> AddTask1()));
      },
      backgroundColor: Colors.pink[100],
        child: Icon(Icons.add),
      ),
    );
  }
}
