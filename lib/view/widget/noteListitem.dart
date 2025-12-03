import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:note_app/core/constant/colors.dart';
import 'package:note_app/model/noteModel.dart';
import 'package:note_app/view/screen/noteView.dart';

class NotesListitem extends StatelessWidget {
  final NoteModel noteModel;
  final Function onDelete;
  final Function onUpdate;

  const NotesListitem({
    super.key,
    required this.noteModel,
    required this.onDelete,
    required this.onUpdate,
  });

  @override
  Widget build(BuildContext context) {
    return Slidable(
      startActionPane: ActionPane(
        motion: StretchMotion(),
        children: [
          SlidableAction(
            foregroundColor: AppColors.primary,
            onPressed: (context) {
              onDelete();
            },
            icon: Icons.delete,
            backgroundColor: Colors.transparent,
          ),
        ],
      ),
      endActionPane: ActionPane(
        motion: StretchMotion(),
        children: [
          SlidableAction(
            foregroundColor: AppColors.primary,
            onPressed: (context) {
              onUpdate();
            },
            icon: Icons.edit,
            backgroundColor: Colors.transparent,
          ),
        ],
      ),
      child: Container(
        margin: EdgeInsets.only(top: 15),
        padding: EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: AppColors.secondery,
        ),

        child: ListTile(
          // navigate to note view
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => NoteView(noteModel: noteModel),
              ),
            );
          },
          title: Text(
            noteModel.title,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(width: double.infinity),
                  Text(noteModel.content, maxLines: 1),
                ],
              ),
              const SizedBox(height: 20),
              Text(noteModel.date),
              Text(noteModel.time),
            ],
          ),
        ),
      ),
    );
  }
}
