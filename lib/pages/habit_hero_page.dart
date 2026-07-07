import 'package:flutter/material.dart';
import '../widgets/task_button.dart';

class HabitHeroPage extends StatefulWidget {
  const HabitHeroPage({super.key});

  @override
  State<HabitHeroPage> createState() => _HabitHeroPageState();
}

class _HabitHeroPageState extends State<HabitHeroPage> with SingleTickerProviderStateMixin {
  int _xp = 0;
  int _level = 1;
  String _title = "Boshlovchi";
  Color _mainColor = Colors.blueGrey;
  IconData _icon = Icons.egg_rounded;
  late AnimationController _controller;

  final Map<String, DateTime> _completedHabits = {};

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _addXP(String habitLabel, int points) {
    if (_completedHabits.containsKey(habitLabel)) {
      final dt = _completedHabits[habitLabel]!;
      // Manual vaqt formatlash (intl paketi kerak emas)
      final timeStr = "${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}";
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("✅ $habitLabel bugun soat $timeStr da bajarilgan!"),
          backgroundColor: Colors.green[700],
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    setState(() {
      _completedHabits[habitLabel] = DateTime.now();
      _xp += points;
      _level = (_xp ~/ 100) + 1;

      if (_level < 3) {
        _title = "Yangi boshlovchi"; _icon = Icons.egg_rounded; _mainColor = Colors.blueGrey;
      } else if (_level < 7) {
        _title = "Harakatdagi jangchi"; _icon = Icons.catching_pokemon; _mainColor = Colors.green;
      } else if (_level < 15) {
        _title = "Intizom ustasi"; _icon = Icons.bolt; _mainColor = Colors.orange;
      } else {
        _title = "Afsonaviy qahramon"; _icon = Icons.auto_awesome; _mainColor = Colors.purple;
      }
    });
  }

  void _showStatus() {
    final allHabits = ["Kitob", "Sport", "Kod", "Uy ishi", "Uyqu"];
    final notDone = allHabits.where((h) => !_completedHabits.containsKey(h)).toList();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Kunlik hisobot"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (notDone.isEmpty)
              const Text("Barakalla! Hamma odatlar bajarildi! 🏆")
            else ...[
              const Text("Bajarilmagan ishlar:"),
              const SizedBox(height: 10),
              ...notDone.map((h) => Text("• $h", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.red))),
            ]
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Tushunarli")),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double progress = (_xp % 100) / 100;
    bool hasUnfinished = _completedHabits.length < 5;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: Stack(
        children: [
          Positioned(top: -100, right: -100, child: CircleAvatar(radius: 150, backgroundColor: _mainColor.withValues(alpha: 0.1))),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        const Text("Xush kelibsiz,", style: TextStyle(color: Colors.grey)),
                        Text("Qahramon!", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                      ]),
                      GestureDetector(
                        onTap: _showStatus,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)]),
                          child: Row(children: [
                            Icon(Icons.stars, color: Colors.amber[700], size: 20),
                            const SizedBox(width: 4),
                            Text("$_xp XP", style: const TextStyle(fontWeight: FontWeight.bold)),
                            if (hasUnfinished) Icon(Icons.warning_amber_rounded, color: Colors.red, size: 20),
                          ]),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AnimatedBuilder(
                          animation: _controller,
                          builder: (context, child) => Transform.translate(offset: Offset(0, _controller.value * -15), child: child),
                          child: Container(
                            padding: const EdgeInsets.all(50),
                            decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: [BoxShadow(color: _mainColor.withValues(alpha: 0.2), blurRadius: 40, spreadRadius: 5)]),
                            child: Icon(_icon, size: 100, color: _mainColor),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(_title, style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: _mainColor)),
                        Text("LEVEL $_level", style: TextStyle(color: _mainColor, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24)),
                    child: Column(children: [
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                        const Text("Jarayon", style: TextStyle(fontWeight: FontWeight.bold)),
                        Text("${(progress * 100).toInt()}%", style: TextStyle(color: _mainColor, fontWeight: FontWeight.bold)),
                      ]),
                      const SizedBox(height: 10),
                      LinearProgressIndicator(value: progress, minHeight: 8, borderRadius: BorderRadius.circular(10), color: _mainColor),
                    ]),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(30),
                  decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(35))),
                  child: Column(children: [
                    const Align(alignment: Alignment.centerLeft, child: Text("Bugungi odatlar", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18))),
                    const SizedBox(height: 20),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(children: [
                        _buildTaskItem("Kitob", 20, Icons.menu_book, Colors.blue),
                        _buildTaskItem("Sport", 35, Icons.fitness_center, Colors.red),
                        _buildTaskItem("Kod", 25, Icons.code, Colors.indigo),
                        _buildTaskItem("Uy ishi", 30, Icons.assignment, Colors.teal),
                        _buildTaskItem("Uyqu", 15, Icons.bedtime, Colors.amber),
                      ]),
                    ),
                  ]),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTaskItem(String label, int points, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.only(right: 20),
      child: TaskButton(
        label: label,
        points: points,
        icon: icon,
        color: color,
        isCompleted: _completedHabits.containsKey(label),
        onTap: () => _addXP(label, points),
      ),
    );
  }
}
