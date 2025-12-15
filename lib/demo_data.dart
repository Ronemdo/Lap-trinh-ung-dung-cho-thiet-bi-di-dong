import 'package:flutter/material.dart';


import 'classroom_screen.dart';      // Bài 1
import 'home_screen.dart';           // Bài 2
import 'color_timer_screen.dart';    // Bài 3
import 'bmi_feedback_screen.dart';   // Bài 4
import 'product_list_page.dart';     // Bài 5
import 'login_page.dart';            // Bài 6

class DemoItem {
  final String title;
  final Widget widget;
  
  const DemoItem(this.title, this.widget);
}

final List<DemoItem> demoItems = [
  // Bài 1
  DemoItem(
    "1. Classroom", 
    const ClassroomScreen()
  ),

  // Bài 2
  DemoItem(
    "2. Guide To Layout", 
    const HomeScreen()
  ),

  // Bài 3
  DemoItem(
    "3. Color & Timer", 
    const ColorTimerScreen()
  ),

  // Bài 4
  DemoItem(
    "4. BMI & Feedback", 
    const BmiFeedbackScreen()
  ),

  // Bài 5 
  DemoItem(
    "5. Web API", 
    ProductListPage()
  ),

  // Bài 6
  DemoItem(
    "6. Login & Profile", 
    LoginPage()
  ),
];