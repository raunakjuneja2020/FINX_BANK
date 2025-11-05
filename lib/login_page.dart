import 'package:flutter/material.dart';
import 'api_service.dart';

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  String _accountNumber = '', _password = '';
  bool _loading = false;
  String _error = '';

  void _submit() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      setState(() { _loading = true; _error = ''; });

      final result = await loginCustomer(_accountNumber, _password);

      setState(() { _loading = false; });

      if (result['success'] == true) {
        Navigator.pushReplacementNamed(context, '/home');
      } else {
        setState(() { _error = result['error'] ?? 'Login failed'; });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        iconTheme: IconThemeData(color: Color(0xFFD6223B)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: EdgeInsets.all(32),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Welcome back\nContinue to sign in!',
                style: TextStyle(color: Color(0xFFD6223B), fontSize: 28, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 32),
              TextFormField(
                style: TextStyle(color: Colors.white),
                decoration: InputDecoration(labelText: 'Account Number'),
                keyboardType: TextInputType.number,
                validator: (value) => value != null && value.length >= 6 ? null : 'Enter valid account number',
                onSaved: (value) => _accountNumber = value!,
              ),
              SizedBox(height: 16),
              TextFormField(
                style: TextStyle(color: Colors.white),
                decoration: InputDecoration(labelText: 'Password', suffixIcon: Icon(Icons.visibility, color: Colors.white70)),
                obscureText: true,
                validator: (value) => value != null && value.length >= 6 ? null : 'Password 6+ chars',
                onSaved: (value) => _password = value!,
              ),
              SizedBox(height: 8),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () { /* TODO: Forgot password */ },
                  child: Text("Forgot Password?", style: TextStyle(color: Color(0xFFD6223B))),
                ),
              ),
              SizedBox(height: 16),
              if (_loading) Center(child: CircularProgressIndicator()),
              if (_error.isNotEmpty)
                Center(child: Text(_error, style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold))),
              ElevatedButton(
                onPressed: _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFFD6223B),
                  minimumSize: Size.fromHeight(50),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: Text('Sign In', style: TextStyle(color: Colors.black)),
              ),
              SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Don't have an account?", style: TextStyle(color: Colors.white)),
                  TextButton(
                    onPressed: () => Navigator.pushNamed(context, '/signup'),
                    child: Text("Sign Up", style: TextStyle(color: Color(0xFFD6223B))),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
