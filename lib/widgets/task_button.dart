import 'package:flutter/material.dart';

class TaskButton extends StatelessWidget {
  final String label;
  final int points;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  final bool isCompleted;

  const TaskButton({
    super.key,
    required this.label,
    required this.points,
    required this.icon,
    required this.color,
    required this.onTap,
    this.isCompleted = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap, // Bosilganda ogohlantirish yoki bajarish uchun doim ochiq
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: isCompleted
                  ? Colors.green.withValues(alpha: 0.2)
                  : color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
              border: isCompleted
                  ? Border.all(color: Colors.green, width: 2)
                  : null,
            ),
            child: Icon(
                isCompleted ? Icons.check : icon,
                color: isCompleted ? Colors.green : color,
                size: 28
            ),
          ),
        ),
        const SizedBox(height: 5),
        Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: isCompleted ? Colors.grey : Colors.black87,
              decoration: isCompleted ? TextDecoration.lineThrough : null,
            )
        ),
        Text(
          isCompleted ? "Bajarildi" : "+$points XP",
          style: TextStyle(
            fontSize: 10,
            color: isCompleted ? Colors.green : color,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}