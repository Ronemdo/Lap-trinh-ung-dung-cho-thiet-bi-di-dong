import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

class ColorTimerScreen extends StatefulWidget {
  const ColorTimerScreen({super.key});

  @override
  State<ColorTimerScreen> createState() => _ColorTimerScreenState();
}

class _ColorTimerScreenState extends State<ColorTimerScreen> {
  int _selectedIndex = 0;

  final List<Widget> _tabs = [
    const CounterTab(),   
    const TimerTab(),     
    const ColorTab(),     
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: IndexedStack(
        index: _selectedIndex,
        children: _tabs,
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.exposure_plus_1), label: 'Bộ đếm'),
          BottomNavigationBarItem(icon: Icon(Icons.timer), label: 'Đồng hồ'),
          BottomNavigationBarItem(icon: Icon(Icons.palette), label: 'Đổi màu'),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        onTap: (index) => setState(() => _selectedIndex = index),
      ),
    );
  }
}


class CounterTab extends StatefulWidget {
  const CounterTab({super.key});
  @override
  State<CounterTab> createState() => _CounterTabState();
}

class _CounterTabState extends State<CounterTab> {
  int _counter = 0;

  void _decrease() => setState(() => _counter--);
  void _increase() => setState(() => _counter++);
  void _reset() => setState(() => _counter = 0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      
      appBar: AppBar(
        title: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.calculate, size: 28), 
            SizedBox(width: 10),
            Text("Ứng dụng Đếm Số"),
          ],
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      
      
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, 
          children: [
            
            const Text(
              "Giá trị hiện tại:",
              style: TextStyle(fontSize: 24, color: Colors.black87),
            ),
            
            const SizedBox(height: 20), 

            Text(
              '$_counter', 
              style: const TextStyle(
                fontSize: 100, 
                fontWeight: FontWeight.bold,
                color: Colors.red, 
              ),
            ),

            const SizedBox(height: 50), 

            
            Row(
              mainAxisAlignment: MainAxisAlignment.center, 
              children: [
                
                ElevatedButton.icon(
                  onPressed: _decrease,
                  icon: const Icon(Icons.remove), 
                  label: const Text("Giảm"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red, 
                    foregroundColor: Colors.white, 
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  ),
                ),

                const SizedBox(width: 20), 

                
                ElevatedButton.icon(
                  onPressed: _reset,
                  icon: const Icon(Icons.refresh), 
                  label: const Text("Đặt lại"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey, 
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  ),
                ),

                const SizedBox(width: 20),
                ElevatedButton.icon(
                  onPressed: _increase,
                  icon: const Icon(Icons.add), 
                  label: const Text("Tăng"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green, 
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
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


class TimerTab extends StatefulWidget {
  const TimerTab({super.key});
  @override
  State<TimerTab> createState() => _TimerTabState();
}

class _TimerTabState extends State<TimerTab> {
  final TextEditingController _controller = TextEditingController();
  Timer? _timer;
  int _currentSeconds = 0;
  bool _isRunning = false;

  String get _timerString {
    int minutes = _currentSeconds ~/ 60;
    int seconds = _currentSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  void _startTimer() {
    if (_controller.text.isEmpty || _isRunning) return;
    setState(() {
      _currentSeconds = int.tryParse(_controller.text) ?? 0;
      _isRunning = true;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_currentSeconds > 0) _currentSeconds--;
        else _stopTimer();
      });
    });
  }

  void _stopTimer() {
    _timer?.cancel();
    setState(() { _isRunning = false; _currentSeconds = 0; });
  }

  void _resetTimer() {
    _timer?.cancel();
    _controller.clear();
    setState(() { _isRunning = false; _currentSeconds = 0; });
  }

   @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.hourglass_bottom, size: 24),
            SizedBox(width: 10),
            Text("Bộ đếm thời gian"),
          ],
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.black87,
        elevation: 0,
      ),
      body: SingleChildScrollView( 
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              const SizedBox(height: 50), 
              const Text(
                "Nhập số giây cần đếm:",
                style: TextStyle(fontSize: 18, color: Colors.black87),
              ),
              const SizedBox(height: 10),

              
              Container(
                decoration: BoxDecoration(
                  color: Colors.pink[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: TextField(
                  controller: _controller,
                  keyboardType: TextInputType.number,
                  enabled: !_isRunning,
                  textAlign: TextAlign.left,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    hintText: "100",
                    contentPadding: EdgeInsets.all(10),
                  ),
                ),
              ),
              
              const SizedBox(height: 40),

              
              Text(
                _timerString,
                style: const TextStyle(
                  fontSize: 60,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),

              const SizedBox(height: 40),

              
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  
                  ElevatedButton.icon(
                    onPressed: _isRunning ? null : _startTimer,
                    icon: const Icon(Icons.play_arrow),
                    label: const Text("Bắt đầu"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[300],
                      foregroundColor: Colors.black54,
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    ),
                  ),
                  
                  const SizedBox(width: 20), 

                  
                  ElevatedButton.icon(
                    onPressed: _resetTimer,
                    icon: const Icon(Icons.refresh),
                    label: const Text("Đặt lại"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

class ColorTab extends StatefulWidget {
  const ColorTab({super.key});
  @override
  State<ColorTab> createState() => _ColorTabState();
}

class _ColorTabState extends State<ColorTab> {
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

  void _resetColor() => setState(() => _currentIndex = 0);

  @override
  Widget build(BuildContext context) {
    Color currentColor = _colorPalette[_currentIndex]['color'];
    String currentColorName = _colorPalette[_currentIndex]['name'];

    return Scaffold(
      backgroundColor: currentColor,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text("🎨 Đổi màu nền", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Màu hiện tại", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white, shadows: [Shadow(blurRadius: 10, color: Colors.black45, offset: Offset(2, 2))])),
            const SizedBox(height: 10),
            Text(currentColorName, style: const TextStyle(fontSize: 28, color: Colors.white, fontWeight: FontWeight.w500, shadows: [Shadow(blurRadius: 10, color: Colors.black45, offset: Offset(2, 2))])),
            const SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: _changeColor,
                  icon: const Icon(Icons.palette, color: Colors.green),
                  label: const Text("Đổi màu", style: TextStyle(color: Colors.green)),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12)),
                ),
                const SizedBox(width: 20),
                ElevatedButton.icon(
                  onPressed: _resetColor,
                  icon: const Icon(Icons.refresh, color: Colors.grey),
                  label: const Text("Đặt lại", style: TextStyle(color: Colors.grey)),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12)),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}