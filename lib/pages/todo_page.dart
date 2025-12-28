import 'package:flutter/material.dart';
import '../services/local_storage_service.dart';

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  List<String> todos = [];
  TextEditingController controller = TextEditingController();

  @override
  void initState() {
    loadData();
    super.initState();
  }

  Future<void> loadData() async {
    todos = await LocalStorageService.getTodos();
    setState(() {});
  }

  Future<void> saveData() async {
    await LocalStorageService.saveTodos(todos);
  }

  void showTodoDialog({int? index}) {
    if (index != null) controller.text = todos[index];

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Text(index == null ? "Tambah Tugas" : "Edit Tugas"),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            hintText: "Masukkan nama tugas",
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              controller.clear();
              Navigator.pop(context);
            },
            child: const Text("Batal"),
          ),
          ElevatedButton(
            onPressed: () {
              if (controller.text.isEmpty) return;

              if (index == null) {
                todos.add(controller.text);
              } else {
                todos[index] = controller.text;
              }

              controller.clear();
              saveData();
              setState(() {});
              Navigator.pop(context);
            },
            child: const Text("Simpan"),
          ),
        ],
      ),
    );
  }

  void deleteTodo(int index) {
    todos.removeAt(index);
    saveData();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        title: const Text("List Tugas"),
        centerTitle: true,
        elevation: 2,
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showTodoDialog(),
        icon: const Icon(Icons.add),
        label: const Text("Tambah"),
      ),

      body: todos.isEmpty
          ? const Center(
              child: Text(
                "Belum ada tugas 🙂",
                style: TextStyle(fontSize: 16),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: todos.length,
              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Card(
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(12),

                      leading: CircleAvatar(
                        backgroundColor: Colors.teal.shade200,
                        child: const Icon(Icons.task_alt),
                      ),

                      title: Text(
                        todos[index],
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit, color: Colors.blue),
                            onPressed: () => showTodoDialog(index: index),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => deleteTodo(index),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
