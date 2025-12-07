import 'package:note_bloc_app/Model/model.dart';

abstract class NoteEvent{}

class AddDataEvent extends NoteEvent{
  Note_Model note_model;
  AddDataEvent({required this.note_model});
}

class UpdateDataEvent extends NoteEvent{
  int id;
  String title;
  String desc;
  UpdateDataEvent({required this.id,required this.title,required this.desc});
}

class DeleteDataevent extends NoteEvent{
  int id;
  DeleteDataevent({required this.id});

}

class FetchDataEvent extends NoteEvent{}