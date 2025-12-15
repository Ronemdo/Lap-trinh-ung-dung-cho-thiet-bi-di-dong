import 'package:flutter/material.dart';

class RegisterPage extends StatefulWidget {
  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  
  String _fullName = ''; 
  String _email = '';
  String _password = '';

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  void _tryRegister() {
    final isValid = _formKey.currentState!.validate();
    FocusScope.of(context).unfocus();

    if (isValid) {
      _formKey.currentState!.save();
      print('Đăng ký với: họ tên: $_fullName, email: $_email');
      Navigator.of(context).pop(); 
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Đăng ký', style: TextStyle(color: Colors.black87)),
        
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black87), 
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(24.0),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  
                  TextFormField(
                    key: ValueKey('fullname_register'),
                    validator: (v) => (v == null || v.isEmpty) ? 'Vui lòng nhập họ tên.' : null,
                    onSaved: (v) => _fullName = v!,
                    keyboardType: TextInputType.name,
                    decoration: InputDecoration(labelText: 'Họ và Tên'),
                  ),
                  SizedBox(height: 16),

                  
                  TextFormField(
                    key: ValueKey('email_register'),
                    validator: (v) => (v == null || v.isEmpty || !v.contains('@')) ? 'Email không hợp lệ.' : null,
                    onSaved: (v) => _email = v!,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(labelText: 'Địa chỉ Email'),
                  ),
                  SizedBox(height: 16),

                  
                  TextFormField(
                    key: ValueKey('password_register'),
                    controller: _passwordController,
                    validator: (v) => (v == null || v.length < 6) ? 'Mật khẩu phải > 6 ký tự.' : null,
                    onSaved: (v) => _password = v!,
                    obscureText: true,
                    decoration: InputDecoration(labelText: 'Mật khẩu'),
                  ),
                  SizedBox(height: 16),

                  
                  TextFormField(
                    key: ValueKey('confirm_password_register'),
                    validator: (v) {
                      if (v != _passwordController.text) return 'Mật khẩu không khớp.';
                      return null;
                    },
                    obscureText: true,
                    decoration: InputDecoration(labelText: 'Xác nhận Mật khẩu'),
                  ),
                  SizedBox(height: 30),

                  
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _tryRegister,
                      child: Text('Đăng ký', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      
                    ),
                  ),
                  SizedBox(height: 10),
                  
                  
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text('Tôi đã có tài khoản', style: TextStyle(color: Colors.deepPurple)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}