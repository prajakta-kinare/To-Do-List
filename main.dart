import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(debugShowCheckedModeBanner: false, home: TodoPage()),
  );
}

// Todo Model
class Todo {
  final String title;
  bool done;

  Todo(this.title, {this.done = false});
}

// Main App
class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final List<Todo> todos = [];
  final TextEditingController controller = TextEditingController();

  // Add Task
  void addTask() {
    final text = controller.text.trim();

    if (text.isEmpty) return;

    setState(() {
      todos.add(Todo(text));
    });

    controller.clear();
  }

  // Dispose Controller
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final remaining = todos.where((task) => !task.done).length;

    return Scaffold(
      appBar: AppBar(
        title: Text('To-Do List ($remaining left)'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: Column(
        children: [
          // Text Field and Add Button
          Padding(
            padding: const EdgeInsets.all(12),

            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,

                    onSubmitted: (_) => addTask(),

                    decoration: const InputDecoration(
                      hintText: 'Enter your task',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),

                IconButton(
                  onPressed: addTask,
                  icon: const Icon(
                    Icons.add_circle,
                    color: Colors.blue,
                    size: 35,
                  ),
                ),
              ],
            ),
          ),

          // Task List
          Expanded(
            child: todos.isEmpty
                ? const Center(
                    child: Text(
                      'Nothing to do. Add a task!',
                      style: TextStyle(fontSize: 18, color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    itemCount: todos.length,

                    itemBuilder: (context, index) {
                      final todo = todos[index];

                      return Dismissible(
                        key: ObjectKey(todo),

                        onDismissed: (_) {
                          setState(() {
                            todos.remove(todo);
                          });
                        },

                        background: Container(
                          color: Colors.red,
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 20),
                          child: const Icon(Icons.delete, color: Colors.white),
                        ),

                        child: CheckboxListTile(
                          title: Text(
                            todo.title,

                            style: TextStyle(
                              decoration: todo.done
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                          ),

                          value: todo.done,

                          onChanged: (value) {
                            setState(() {
                              todo.done = value ?? false;
                            });
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
