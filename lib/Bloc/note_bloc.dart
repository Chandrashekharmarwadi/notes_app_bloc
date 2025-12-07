import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_bloc_app/Bloc/note_event.dart';
import 'package:note_bloc_app/Bloc/note_state.dart';
import 'package:note_bloc_app/Database/database.dart';
import 'package:note_bloc_app/Model/model.dart';

class notes_Bloc extends Bloc<NoteEvent, notesState> {
  DbHelper dbHelper;
  notes_Bloc({required this.dbHelper}) : super(InitialState()) {
    on<AddDataEvent>((event, emit) async {
      emit(LoadingState());
      bool check = await dbHelper.addData(event.note_model);
      if (check) {
        var arrnote = await dbHelper.getNotes();
        emit(LoadedState(arrNotes: arrnote));
      } else {
        emit(ErrorState(error: "Data Not Added"));
      }
    });
    on<FetchDataEvent>((event, emit) async {
      emit(LoadingState());
      var arrenotes = await dbHelper.getNotes();
      emit(LoadedState(arrNotes: arrenotes));
    });
    on<UpdateDataEvent>((event, emit) async {
      emit(LoadingState());
      bool check = await dbHelper.updateData(
        Note_Model(title: event.title, desc: event.desc, noteId: event.id),
      );
      if(check){
        var arrnotes = await dbHelper.getNotes();
        emit(LoadedState(arrNotes: arrnotes));
      }
    });
    on<DeleteDataevent>((event,emit)async{
      emit(LoadingState());
      bool check = await dbHelper.deleteData(event.id);
      if(check){
        var arrnotes = await dbHelper.getNotes();
        emit(LoadedState(arrNotes: arrnotes));
      }
    });
  }
}
