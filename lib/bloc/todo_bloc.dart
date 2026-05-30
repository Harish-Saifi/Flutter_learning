import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:to_do_app/models/to_do_model.dart';
part 'todo_event.dart';

class TodoBloc  extends Bloc<TodoEvent,List<ToDoModel>>{
   TodoBloc():super([]){
     on<AddTaskEvent>((event,emit){
       ToDoModel todo = ToDoModel(event.title,event.descirption,DateTime.now());
       emit([...state,todo]);
     });

     on<DeleteTaskEvent>((event,emit){
          List<ToDoModel> updated = List.from(state);
          updated.removeAt(event.idx);
          emit([...updated]);
     });

   }

}