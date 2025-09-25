import 'package:flutter/material.dart';

class TaskItem extends StatelessWidget {
  final int id;
  final String title;
  final bool isComplete;
  final Function(int, bool) onToggle;
  final Function(int) onDelete;

  const TaskItem({
    super.key,
    required this.id,
    required this.title,
    required this.isComplete,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: Colors.grey[850],
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 6,
            offset: const Offset(2, 4),
          ),
        ],
      ),
      child: ListTile(
        leading: IconButton(
          icon: Icon(
            isComplete ? Icons.check_circle : Icons.radio_button_unchecked,
            color: isComplete ? Colors.greenAccent : Colors.grey,
          ),
          onPressed: () => onToggle(id, isComplete),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 18,
            color: Colors.white,
            decoration: isComplete ? TextDecoration.lineThrough : null,
          ),
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: () => onDelete(id),
        ),
      ),
    );
  }
}
