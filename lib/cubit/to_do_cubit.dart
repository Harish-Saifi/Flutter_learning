import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:to_do_app/models/to_do_model.dart';

class ToDoCubit  extends Cubit<List<ToDoModel>>{
   ToDoCubit(): super([]);

   void addTask(String title, String description){
        ToDoModel todo = ToDoModel(title, description, DateTime.now());
        emit([...state,todo]);
   }

   void deleteTask(int index){
      state.removeAt(index);
      emit([...state]);
   }
}