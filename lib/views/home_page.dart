import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/todo_controller.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = context.watch<TodoController>();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),

      body: Column(
        children: [
          // 🔥 HEADER
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Color(0xFF6A1B9A),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "To-Do Manager",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),

                // 🔥 STATISTIK (SUDAH ADA ICON WARNA)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _card("Total", ctrl.totalCount, Icons.list, Colors.white),
                    _card("Aktif", ctrl.activeCount, Icons.work, Colors.orange),
                    _card("Selesai", ctrl.completedCount,
                        Icons.check_circle, Colors.green),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // 🔥 TITLE
          const Padding(
            padding: EdgeInsets.all(10),
            child: Row(
              children: [
                Icon(Icons.fact_check, color: Color(0xFF6A1B9A)),
                SizedBox(width: 5),
                Text(
                  "Daftar Tugas",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),

          // 🔥 LIST
          Expanded(
            child: ListView.builder(
              itemCount: ctrl.todos.length,
              itemBuilder: (context, index) {
                final todo = ctrl.todos[index];

                return Container(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF3F3F3),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: ListTile(
                    leading: Checkbox(
                      value: todo.completed,
                      activeColor: const Color(0xFF6A1B9A),
                      onChanged: (_) => ctrl.toggleTodo(todo.id),
                    ),

                    // 🔥 ICON ❗ PINDAH KE TITLE (SEPERTI DOSEN)
                    title: Row(
                      children: [
                        if (todo.isImportant)
                          const Padding(
                            padding: EdgeInsets.only(right: 6),
                            child: Icon(Icons.error,
                                color: Colors.red, size: 16),
                          ),
                        Expanded(
                          child: Text(
                            todo.title,
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              decoration: todo.completed
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                          ),
                        ),
                      ],
                    ),

                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => ctrl.removeTodo(todo.id),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),

      // 🔥 BUTTON BAWAH
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 10, right: 10),
        child: FloatingActionButton.extended(
          backgroundColor: const Color(0xFF6A1B9A),
          foregroundColor: Colors.white,
          onPressed: () => Navigator.pushNamed(context, '/add'),
          icon: const Icon(Icons.add),
          label: const Text("Tambah Tugas"),
        ),
      ),
    );
  }

  // 🔥 CARD STATISTIK (SUDAH ADA ICON)
  Widget _card(String title, int count, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white24,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 5),
          Text(title, style: const TextStyle(color: Colors.white)),
          Text(
            "$count",
            style: const TextStyle(
              fontSize: 18,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}