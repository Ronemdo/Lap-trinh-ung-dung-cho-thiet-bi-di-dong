import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'register_page.dart';
import 'profile_page.dart';
import 'user_model.dart';

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  
  String _username = 'emilys'; 
  String _password = 'emilyspass';
  bool _isLoading = false;
  bool _obscureText = true;

  Future<void> _tryLogin() async {
    final isValid = _formKey.currentState!.validate();
    if (!isValid) return;
    
    _formKey.currentState!.save();
    FocusScope.of(context).unfocus();

    setState(() { _isLoading = true; });

    var client = http.Client();
    try {
      final url = Uri.parse('https://dummyjson.com/auth/login');
      final response = await client.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'username': _username, 'password': _password}),
      );

      final Map<String, dynamic> responseData = json.decode(response.body);

      if (response.statusCode == 200) {
        User user = User.fromJson(responseData);
        
        
        if (!mounted) return;
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => ProfilePage(user: user)),
        );
        
        
      } else {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(responseData['message'] ?? 'Đăng nhập thất bại')),
        );
      }
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Lỗi kết nối: $error')),
      );
    } finally {
      if (mounted) setState(() { _isLoading = false; });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Đăng nhập"), backgroundColor: Colors.deepPurple, foregroundColor: Colors.white),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextFormField(
                initialValue: _username,
                decoration: InputDecoration(labelText: 'Username', prefixIcon: Icon(Icons.person)),
                validator: (value) => (value!.isEmpty) ? 'Vui lòng nhập username' : null,
                onSaved: (value) => _username = value!,
              ),
              SizedBox(height: 16),
              TextFormField(
                initialValue: _password,
                obscureText: _obscureText,
                decoration: InputDecoration(
                  labelText: 'Mật khẩu',
                  prefixIcon: Icon(Icons.lock),
                  suffixIcon: IconButton(
                    icon: Icon(_obscureText ? Icons.visibility_off : Icons.visibility),
                    onPressed: () => setState(() => _obscureText = !_obscureText),
                  ),
                ),
                validator: (value) => (value!.isEmpty) ? 'Vui lòng nhập mật khẩu' : null,
                onSaved: (value) => _password = value!,
              ),
              SizedBox(height: 30),
              if (_isLoading)
                CircularProgressIndicator()
              else
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _tryLogin,
                    child: Text('Đăng nhập'),
                  ),
                ),
              SizedBox(height: 10),
              TextButton(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => RegisterPage())),
                child: Text('Chưa có tài khoản? Đăng ký ngay'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}