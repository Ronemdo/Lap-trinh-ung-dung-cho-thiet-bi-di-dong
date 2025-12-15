import 'package:flutter/material.dart';

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int _counter = 0; 

  void _decrease() {
    setState(() {
      _counter--; 
    });
  }

  void _increase() {
    setState(() {
      _counter++;
    });
  }

  void _reset() {
    setState(() {
      _counter = 0; 
    });
  }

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