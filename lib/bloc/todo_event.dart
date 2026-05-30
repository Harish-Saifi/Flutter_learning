part of 'todo_bloc.dart';

sealed class TodoEvent {}

class AddTaskEvent extends TodoEvent {
   String title;
   String descirption;
   AddTaskEvent(this.title,this.descirption);
}

class DeleteTaskEvent extends TodoEvent {
   int idx;
   DeleteTaskEvent(this.idx);
}