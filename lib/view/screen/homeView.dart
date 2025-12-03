import 'package:flutter/material.dart' hide SearchBar;
import 'package:lottie/lottie.dart';
//import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:note_app/core/constant/colors.dart';
import 'package:note_app/data/local_data_sourse.dart';
import 'package:note_app/model/noteModel.dart';

import 'package:note_app/view/screen/editView.dart';
import 'package:note_app/view/widget/NotesCounter.dart';
import 'package:note_app/view/widget/floatButton.dart';
//import 'package:note_app/view/screen/noteView.dart';
import 'package:note_app/view/widget/noteListitem.dart';
import 'package:note_app/view/widget/searchBar.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  List<NoteModel> data = [];

  //add new note to list notes

  //delete note from list
  void deleteNote(NoteModel noteModel) async {
    // data.remove(noteModel);
    // setState(() {});
    if (await LocalDataSourse.deleteNote(noteModel.id)) {
      getData();
      setState(() {});
    }
  }

  //update note
  void updateNote(
    NoteModel note,
    //NoteModel newNote,
    String newTitle,
    String newContent,
  ) async {
    // data = data.map((e) => e == note ? newNote : e).toList();
    final NoteModel newNote = NoteModel(
      id: note.id,
      title: newTitle,
      content: newContent,
      date: note.date,
      time: note.time,
    );
    if (await LocalDataSourse.updateNote(note.id, newNote)) {
      getData();
      setState(() {});
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Success"), backgroundColor: Colors.green),
      );
    } else {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Failed"), backgroundColor: Colors.red),
      );
    }
  }

  getData() async {
    data = await LocalDataSourse.getNotes();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    getData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: PopupMenuButton(
          itemBuilder: (context) {
            return [];
          },
        ),
        centerTitle: true,
        title: const Text("Note App"),
        actions: [
          IconButton(
            onPressed: () {
              showSearch(
                context: context,
                delegate: SearchBar(data: data),
              );
            },
            icon: const Icon(Icons.search_rounded),
          ),
        ],
      ),
      body: data.isEmpty
          ? Center(
              child: Lottie.asset(
                'asset/lottie/2.json',
                repeat: true,
                height: 250,
              ),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                NotesCounter(data: data),

                Expanded(
                  child: RefreshIndicator(
                    child: ListView.builder(
                      padding: EdgeInsets.all(15),
                      itemCount: data.length,
                      itemBuilder: (context, index) {
                        final note = data[index];
                        return NotesListitem(
                          noteModel: note,
                          onDelete: () {
                            deleteNote(note);
                          },
                          onUpdate: () {
                            showModalBottomSheet(
                              context: context,
                              builder: (context) {
                                return EditNote(
                                  note: note,
                                  onPressed: (title, content) {
                                    updateNote(note, title, content);
                                  },
                                );
                              },
                            );
                          },
                        );
                      },
                    ),
                    onRefresh: () {
                      return getData();
                    },
                  ),
                ),
              ],
            ),
      floatingActionButton: FloatButton(
        onAdd: () {
          getData();
        },
        //addNewNote:
        // addNewNote: () {

        //}, onAdd: () { getData(); },
      ),
    );
  }
}
