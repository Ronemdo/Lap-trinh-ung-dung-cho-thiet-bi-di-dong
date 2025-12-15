import 'package:flutter/material.dart';

class BmiFeedbackScreen extends StatefulWidget {
  const BmiFeedbackScreen({super.key});

  @override
  State<BmiFeedbackScreen> createState() => _BmiFeedbackScreenState();
}

class _BmiFeedbackScreenState extends State<BmiFeedbackScreen> {
  int _selectedIndex = 0;

  final List<Widget> _tabs = [
    const BmiTab(),       
    const FeedbackTab(), 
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
          BottomNavigationBarItem(icon: Icon(Icons.health_and_safety), label: 'Tính BMI'),
          BottomNavigationBarItem(icon: Icon(Icons.feedback), label: 'Phản hồi'),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.teal, 
        unselectedItemColor: Colors.grey,
        onTap: (index) => setState(() => _selectedIndex = index),
      ),
    );
  }
}


class BmiTab extends StatefulWidget {
  const BmiTab({super.key});
  @override
  State<BmiTab> createState() => _BmiTabState();
}

class _BmiTabState extends State<BmiTab> {
  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();
  double? _bmiResult;
  String _classification = "";

  void _calculateBMI() {
    String heightText = _heightController.text;
    String weightText = _weightController.text;
    if (heightText.isEmpty || weightText.isEmpty) return;

    double height = double.tryParse(heightText) ?? 0;
    double weight = double.tryParse(weightText) ?? 0;

    if (height <= 0 || weight <= 0) {
      setState(() {
        _classification = "Vui lòng nhập số dương > 0";
        _bmiResult = 0;
      });
      return;
    }
    double bmi = weight / (height * height);
    String resultText = "";
    if (bmi < 18.5) resultText = "Thiếu cân";
    else if (bmi >= 18.5 && bmi <= 24.9) resultText = "Bình thường";
    else if (bmi >= 25 && bmi <= 29.9) resultText = "Thừa cân";
    else resultText = "Béo phì";

    setState(() {
      _bmiResult = bmi;
      _classification = resultText;
    });
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(title: const Text('Tính chỉ số BMI'), backgroundColor: Colors.teal),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Icon(Icons.health_and_safety, size: 80, color: Colors.teal),
            TextField(controller: _heightController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Chiều cao (m)', icon: Icon(Icons.height))),
            TextField(controller: _weightController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Cân nặng (kg)', icon: Icon(Icons.monitor_weight))),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _calculateBMI, child: const Text("TÍNH BMI")),
            const SizedBox(height: 20),
            if (_bmiResult != null && _bmiResult! > 0)
              Text("BMI: ${_bmiResult!.toStringAsFixed(2)} - $_classification", style: const TextStyle(fontSize: 20, color: Colors.red)),
          ],
        ),
      ),
    );
  }
}


class FeedbackTab extends StatefulWidget {
  const FeedbackTab({super.key});
  @override
  State<FeedbackTab> createState() => _FeedbackTabState();
}

class _FeedbackTabState extends State<FeedbackTab> {
  
  int _selectedRating = 5; 
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();

  
  void _submitFeedback() {
    
    FocusScope.of(context).unfocus();
    String name = _nameController.text;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Cảm ơn $name đã đánh giá $_selectedRating sao!'),
        backgroundColor: Colors.green,
      ),
    );
    
    
    _nameController.clear();
    _contentController.clear();
    setState(() {
      _selectedRating = 5;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gửi phản hồi'),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Họ tên',
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            InputDecorator(
              decoration: const InputDecoration(
                labelText: 'Đánh giá (1 - 5 sao)',
                prefixIcon: Icon(Icons.star),
                border: OutlineInputBorder(),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<int>(
                  value: _selectedRating, 
                  isDense: true,
                  onChanged: (int? newValue) {
                    setState(() {
                      _selectedRating = newValue!; 
                    });
                  },
                  items: [1, 2, 3, 4, 5].map((int value) {
                    return DropdownMenuItem<int>(
                      value: value,
                      child: Text('$value sao'),
                    );
                  }).toList(),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _contentController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Nội dung góp ý',
                prefixIcon: Icon(Icons.message),
                alignLabelWithHint: true,
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _submitFeedback, 
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                child: const Text('Gửi phản hồi', style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}