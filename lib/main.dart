import 'package:flutter/material.dart';
import 'demo_data.dart'; 

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tổng hợp Bài tập',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        useMaterial3: true,
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    
    final currentItem = demoItems[_selectedIndex];

    return Scaffold(
      
      appBar: AppBar(
        title: Text(currentItem.title),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),

      
      drawer: Drawer(
        child: Column(
          children: [
            
            const UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: Colors.deepPurple),
              accountName: Text("Nguyễn Nhật Nam"),
              accountEmail: Text("22T1020247@husc.edu.vn"),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.account_box, color: Colors.deepPurple, size: 30),
              ),
            ),
            
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: demoItems.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: Icon(
                      Icons.arrow_forward_ios,
                      color: _selectedIndex == index ? Colors.deepPurple : Colors.grey,
                    ),
                    title: Text(
                      demoItems[index].title,
                      style: TextStyle(
                        fontWeight: _selectedIndex == index ? FontWeight.bold : FontWeight.normal,
                        color: _selectedIndex == index ? Colors.deepPurple : Colors.black87,
                      ),
                    ),
                    
                    selected: _selectedIndex == index,
                    selectedTileColor: Colors.deepPurple.withOpacity(0.05),
                    onTap: () {
                      setState(() {
                        _selectedIndex = index;
                      });
                      Navigator.pop(context); 
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),

      body: Container(
      
        key: ValueKey(_selectedIndex), 
        child: currentItem.widget,
      ),
    );
  }
}