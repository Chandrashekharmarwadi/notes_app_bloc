import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_bloc_app/Bloc/note_bloc.dart';
import 'package:note_bloc_app/Bloc/note_event.dart';
import 'package:note_bloc_app/Bloc/note_state.dart';
import 'package:note_bloc_app/Model/model.dart';
import 'package:note_bloc_app/Widgets/custom_button.dart';
import 'package:note_bloc_app/Widgets/custom_text_field.dart';

class AddData extends StatefulWidget {
  const AddData({super.key});

  @override
  State<AddData> createState() => _AddDataState();
}

class _AddDataState extends State<AddData> {
  TextEditingController titleController = TextEditingController();
  TextEditingController descController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<notes_Bloc,notesState>(
      builder: (context,state){
        return Scaffold(
          appBar: AppBar(backgroundColor: Colors.blue),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomTextField(
                  controller: titleController,
                  textHint: "Enter name",
                  iconData: Icons.person,
                ),
                CustomTextField(
                  controller: descController,
                  textHint: "Enter sirname",
                  iconData: Icons.person,
                ),
                CustomButton(
                  onPressed: () {
                    String title =  titleController.text.toString();
                    String desc = descController.text.toString();
                    if(title==''&& desc==''){
                      return log("Data not Inserted");
                    }
                    else{
                      context.read<notes_Bloc>().add(AddDataEvent(note_model: Note_Model(title: title, desc: desc)));
                    }
                   Navigator.pop(context);

                  },
                  text: "Add Data",
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
