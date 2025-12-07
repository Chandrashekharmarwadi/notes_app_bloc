import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_bloc_app/Bloc/note_bloc.dart';
import 'package:note_bloc_app/Bloc/note_event.dart';
import 'package:note_bloc_app/Widgets/custom_button.dart';
import 'package:note_bloc_app/Widgets/custom_text_field.dart';

class UpdateScreen extends StatefulWidget {
  int? id;
  String title;
  String desc;
  UpdateScreen({
    super.key,
    required this.title,
    required this.desc,
    required this.id,
  });

  @override
  State<UpdateScreen> createState() => _UpdateScreenState();
}

class _UpdateScreenState extends State<UpdateScreen> {
  TextEditingController updateTitle = TextEditingController();
  TextEditingController updateDesc = TextEditingController();

  UpdateDataToUi(int Uiid, String title, String desc) {
    if (title == '' && desc == '') {
      return log("Data Not Updated");
    } else {
      BlocProvider.of<notes_Bloc>(
        context,
      ).add(UpdateDataEvent(id: Uiid, title: title, desc: desc));
    }
  }

  @override
  Widget build(BuildContext context) {
    updateTitle.text = widget.title;
    updateDesc.text = widget.desc;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: Text("Update Date"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomTextField(
              controller: updateTitle,
              textHint: updateTitle.text,
              iconData: Icons.person,
            ),
            CustomTextField(
              controller: updateDesc,
              textHint: updateDesc.text,
              iconData: Icons.person,
            ),
            CustomButton(onPressed: () {
              UpdateDataToUi(widget.id!, updateTitle.text.toString(), updateDesc.text.toString());
              Navigator.pop(context);
            }, text: "Update Data"),
          ],
        ),
      ),
    );
  }
}
