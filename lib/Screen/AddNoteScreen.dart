import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/note_controller.dart';

class AddNoteScreen extends StatelessWidget {
  const AddNoteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final titleController = TextEditingController();
    final contentController = TextEditingController();
    final noteController = Get.find<NoteController>();

    final dynamic argument = Get.arguments;
    final bool isEditing = argument != null;

    if (isEditing) {
      titleController.text = argument.title;
      contentController.text = argument.content;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? "تعديل الملاحظة" : "إضافة ملاحظة جديدة"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(
                    labelText: "العنوان",
                    border: OutlineInputBorder()
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: contentController,
                maxLines: 10,
                decoration: const InputDecoration(
                  labelText: "اكتب ملاحظتك هنا...",
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isEditing ? Colors.orange : Colors.blue,
                  ),
                  onPressed: () {
                    String title = titleController.text.trim();
                    String content = contentController.text.trim();

                    if (title.isNotEmpty) {
                      if (isEditing) {
                        noteController.updateNote(argument.id, title, content);
                      } else {
                        noteController.addNote(title, content);
                      }
                    } else {
                      Get.snackbar("تنبيه", "يرجى كتابة عنوان للملاحظة",
                          snackPosition: SnackPosition.BOTTOM);
                    }
                  },
                  child: Text(
                    isEditing ? "تحديث التعديلات" : "حفظ الملاحظة",
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}