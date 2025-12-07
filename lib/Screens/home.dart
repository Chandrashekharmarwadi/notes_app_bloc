import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_bloc_app/Bloc/note_bloc.dart';
import 'package:note_bloc_app/Bloc/note_event.dart';
import 'package:note_bloc_app/Bloc/note_state.dart';
import 'package:note_bloc_app/Screens/add.dart';
import 'package:note_bloc_app/Screens/update.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    BlocProvider.of<notes_Bloc>(context).add(FetchDataEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.amber, title: Text("Notes App")),
      body: BlocBuilder<notes_Bloc, notesState>(
        builder: (context, state) {
          if (state is LoadingState) {
            return Center(child: CircularProgressIndicator());
          } else if (state is LoadedState) {
            return ListView.builder(
              itemBuilder: (context, index) {
                return ListTile(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => UpdateScreen(
                          title: state.arrNotes[index].title,
                          desc: state.arrNotes[index].desc,
                          id: state.arrNotes[index].noteId,
                        ),
                      ),
                    );
                  },
                  leading: CircleAvatar(
                    child: Text("${index+1}"),
                  ),
                  title: Text("${state.arrNotes[index].title}"),
                  subtitle: Text("${state.arrNotes[index].desc}"),
                  trailing: IconButton(onPressed: (){
                    BlocProvider.of<notes_Bloc>(context).add(DeleteDataevent(id: state.arrNotes[index].noteId!));
                  }, icon: Icon(Icons.delete)),
                );
              },
              itemCount: state.arrNotes.length,
            );
          } else if (state is ErrorState) {
            return Center(child: Text("An error occured ${state.error}"));
          } else {
            return Container();
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => AddData()));
        },
        child: Icon(Icons.add),
        backgroundColor: Colors.blue,
      ),
    );
  }
}
