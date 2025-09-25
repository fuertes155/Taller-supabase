import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../widgets/task_item.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final SupabaseClient supabase = Supabase.instance.client;
  final TextEditingController _controller = TextEditingController();

  List<Map<String, dynamic>> tasks = [];

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  Future<void> _loadTasks() async {
    final response = await supabase.from('task').select().order('id');
    setState(() {
      tasks = List<Map<String, dynamic>>.from(response);
    });
  }

  Future<void> _addTask(String title) async {
    if (title.trim().isEmpty) return;
    await supabase.from('task').insert({'title': title});
    _controller.clear();
    _loadTasks();
  }

  Future<void> _toggleTask(int id, bool isComplete) async {
    await supabase
        .from('task')
        .update({'is_complete': !isComplete})
        .eq('id', id);
    _loadTasks();
  }

  Future<void> _deleteTask(int id) async {
    await supabase.from('task').delete().eq('id', id);
    _loadTasks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        backgroundColor: Colors.green[700],
        title: const Text("🛒 Lista de Compras / To-Do"),
        centerTitle: true,
        elevation: 6,
      ),
      body: Column(
        children: [
          // Campo de texto + botón
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: "Escribe una nueva tarea...",
                      filled: true,
                      fillColor: Colors.grey[850],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      hintStyle: TextStyle(color: Colors.grey[400]),
                    ),
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton.icon(
                  onPressed: () => _addTask(_controller.text),
                  icon: const Icon(Icons.add),
                  label: const Text("Agregar"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green[600],
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                      horizontal: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Lista de tareas
          Expanded(
            child: tasks.isEmpty
                ? const Center(
                    child: Text(
                      "✨ No hay tareas aún.\nAgrega la primera arriba 👆",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey, fontSize: 18),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(10),
                    itemCount: tasks.length,
                    itemBuilder: (context, index) {
                      final task = tasks[index];
                      return TaskItem(
                        id: task['id'] as int,
                        title: task['title'] ?? "",
                        isComplete: task['is_complete'] ?? false,
                        onToggle: _toggleTask,
                        onDelete: _deleteTask,
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
