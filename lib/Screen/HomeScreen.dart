import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Auth/AuthController.dart';
import '../controller/note_controller.dart';
import '../model/note_model.dart';
import 'AddNoteScreen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final AuthController authController = Get.find<AuthController>();
    final NoteController noteController = Get.put(NoteController());

    return Scaffold(
      appBar: AppBar(
        title: const Text("ملاحظاتي"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => authController.logout(),
          )
        ],
      ),
      body: StreamBuilder<List<NoteModel>>(
        stream: noteController.getNotes(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text("حدث خطأ ما: ${snapshot.error}"));
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("لا توجد ملاحظات بعد، أضف واحدة!"));
          }

          final notes = snapshot.data!;

          return ListView.builder(
            itemCount: notes.length,
            itemBuilder: (context, index) {
              var note = notes[index];
              return Card(
                elevation: 2,
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: ListTile(
                  leading: const CircleAvatar(child: Icon(Icons.note)),
                  title: Text(
                    note.title,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    note.content,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.blue),
                        onPressed: () => Get.to(() => const AddNoteScreen(), arguments: note),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _confirmDelete(context, noteController, note.id!),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.to(() => const AddNoteScreen()),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _confirmDelete(BuildContext context, NoteController controller, String id) {
    Get.defaultDialog(
      title: "حذف الملاحظة",
      middleText: "هل أنت متأكد أنك تريد حذف هذه الملاحظة؟",
      textConfirm: "نعم",
      textCancel: "لا",
      confirmTextColor: Colors.white,
      buttonColor: Colors.red,
      onConfirm: () {
        controller.deleteNote(id);
        Get.back();
      },
    );
  }
}