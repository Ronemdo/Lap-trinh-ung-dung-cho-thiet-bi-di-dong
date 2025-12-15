// File: lib/color_screen.dart
import 'package:flutter/material.dart';
import 'dart:math'; 

class ChangeColorScreen extends StatefulWidget {
  const ChangeColorScreen({super.key});

  @override
  State<ChangeColorScreen> createState() => _ChangeColorScreenState();
}

class _ChangeColorScreenState extends State<ChangeColorScreen> {
  final List<Map<String, dynamic>> _colorPalette = [
    {'name': 'Đỏ', 'color': Colors.red},
    {'name': 'Xanh lá', 'color': Colors.green},
    {'name': 'Xanh dương', 'color': Colors.blue},
    {'name': 'Vàng', 'color': Colors.amber},
    {'name': 'Cam', 'color': Colors.orange},
    {'name': 'Tím', 'color': Colors.purple},
    {'name': 'Hồng', 'color': Colors.pink},
    {'name': 'Xám', 'color': Colors.grey},
  ];

  int _currentIndex = 0;

  void _changeColor() {
    setState(() {
      _currentIndex = Random().nextInt(_colorPalette.length);
    });
  }

  void _resetColor() {
    setState(() {
      _currentIndex = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    
    String currentColorName = _colorPalette[_currentIndex]['name'];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.palette,size: 24),
            SizedBox(width: 10),
            Text("Đổi màu nền"),
          ],
        )
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Màu hiện tại",
              style: TextStyle(
                fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white,
                shadows: [Shadow(blurRadius: 10, color: Colors.black45, offset: Offset(2, 2))],
              ),
            ),
            const SizedBox(height: 10),
            Text(
              currentColorName,
              style: const TextStyle(
                fontSize: 28, color: Colors.white, fontWeight: FontWeight.w500,
                shadows: [Shadow(blurRadius: 10, color: Colors.black45, offset: Offset(2, 2))],
              ),
            ),
            const SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: _changeColor,
                  icon: const Icon(Icons.palette, color: Colors.green),
                  label: const Text("Đổi màu", style: TextStyle(color: Colors.green)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                ),
                const SizedBox(width: 20),
                ElevatedButton.icon(
                  onPressed: _resetColor,
                  icon: const Icon(Icons.refresh, color: Colors.grey),
                  label: const Text("Đặt lại", style: TextStyle(color: Colors.grey)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}