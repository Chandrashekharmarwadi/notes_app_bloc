import 'package:note_bloc_app/Model/model.dart';

abstract class notesState{}

class InitialState extends notesState{}

class LoadingState extends notesState{}

class LoadedState extends notesState{
 List<Note_Model> arrNotes;
 LoadedState({required this.arrNotes});
}

class ErrorState extends notesState{
  String error;
  ErrorState({required this.error});
}