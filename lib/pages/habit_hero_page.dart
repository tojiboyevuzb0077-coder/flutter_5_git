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

  void _addXP(int points) {
    setState(() {
      _xp += points;
      _level = (_xp ~/ 100) + 1;

      if (_level < 3) {
        _title = "Yangi boshlovchi";
        _icon = Icons.egg_rounded;
        _mainColor = Colors.blueGrey;
      } else if (_level < 7) {
        _title = "Harakatdagi jangchi";
        _icon = Icons.catching_pokemon;
        _mainColor = Colors.green;
      } else if (_level < 15) {
        _title = "Intizom ustasi";
        _icon = Icons.bolt;
        _mainColor = Colors.orange;
      } else {
        _title = "Afsonaviy qahramon";
        _icon = Icons.auto_awesome;
        _mainColor = Colors.purple;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    double progress = (_xp % 100) / 100;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: Stack(
        children: [
          // Elegant background design
          Positioned(
            top: -100,
            right: -100,
            child: CircleAvatar(
              radius: 150,
              backgroundColor: _mainColor.withValues(alpha: 0.1),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Xush kelibsiz,",
                            style: TextStyle(fontSize: 16, color: Colors.grey),
                          ),
                          Text(
                            "Qahramon!",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.blueGrey[900],
                            ),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.05),
                              blurRadius: 10,
                            )
                          ],
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.stars, color: Colors.amber[700], size: 20),
                            const SizedBox(width: 4),
                            Text(
                              "$_xp XP",
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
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
                        // Floating Hero Icon
                        AnimatedBuilder(
                          animation: _controller,
                          builder: (context, child) {
                            return Transform.translate(
                              offset: Offset(0, _controller.value * -15),
                              child: child,
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.all(50),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: _mainColor.withValues(alpha: 0.2),
                                  blurRadius: 40,
                                  spreadRadius: 5,
                                  offset: const Offset(0, 10),
                                )
                              ],
                            ),
                            child: Icon(_icon, size: 100, color: _mainColor),
                          ),
                        ),
                        const SizedBox(height: 40),
                        Text(
                          _title,
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w900,
                            color: _mainColor,
                            letterSpacing: 1.2,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                          decoration: BoxDecoration(
                            color: _mainColor.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            "$_level-DARAJA",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: _mainColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Progress Card
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.03),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        )
                      ],
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              "Jarayon",
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                            Text(
                              "${(progress * 100).toInt()}%",
                              style: TextStyle(
                                color: _mainColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: LinearProgressIndicator(
                            value: progress,
                            minHeight: 10,
                            color: _mainColor,
                            backgroundColor: _mainColor.withValues(alpha: 0.1),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Keyingi darajagacha ${100 - (_xp % 100)} XP kerak",
                          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                        ),
                      ],
                    ),
                  ),
                ),

                // Task Selector
                Container(
                  padding: const EdgeInsets.all(25),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(35)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 30,
                        offset: Offset(0, -5),
                      )
                    ],
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Odatlar",
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                          ),
                          TextButton(
                            onPressed: () {},
                            child: const Text("Barchasi"),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        physics: const BouncingScrollPhysics(),
                        child: Row(
                          children: [
                            _buildTaskItem("Kitob", 20, Icons.menu_book, Colors.blue),
                            _buildTaskItem("Sport", 35, Icons.fitness_center, Colors.red),
                            _buildTaskItem("Kod", 25, Icons.code, Colors.indigo),
                            _buildTaskItem("Uy ishi", 30, Icons.assignment, Colors.teal),
                            _buildTaskItem("Uyqu", 15, Icons.bedtime, Colors.amber),
                          ],
                        ),
                      ),
                    ],
                  ),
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
        onTap: () => _addXP(points),
      ),
    );
  }
}
