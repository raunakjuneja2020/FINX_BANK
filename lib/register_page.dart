import 'package:flutter/material.dart';
import 'api_service.dart';

class RegisterPage extends StatefulWidget {
  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _dobController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _aadharController = TextEditingController();
  final _addressController = TextEditingController();
  final _ageController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _loading = false;
  String _error = '';
  String _successMessage = '';

  void _submit() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _loading = true;
        _error = '';
        _successMessage = '';
      });

      Map<String, dynamic> customerData = {
        "name": _nameController.text,
        "dob": _dobController.text,
        "phone": _phoneController.text,
        "email": _emailController.text,
        "aadhar": _aadharController.text,
        "address": _addressController.text,
        "age": int.tryParse(_ageController.text) ?? 18,
        "password": _passwordController.text,
      };

      try {
        final result = await registerCustomer(customerData);
        setState(() {
          _loading = false;
          if (result['success'] == true) {
            _successMessage = 'Registration successful! Account Number: ${result['account_number']}';
          } else {
            _error = result['error'] ?? 'Registration failed';
          }
        });
      } catch (e) {
        setState(() {
          _loading = false;
          _error = 'An error occurred: $e';
        });
      }
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _dobController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _aadharController.dispose();
    _addressController.dispose();
    _ageController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Widget _buildTextField(String label, TextEditingController controller,
      {bool obscureText = false, TextInputType? keyboardType}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        style: TextStyle(color: Colors.white),
        decoration: InputDecoration(
            labelText: label,
            labelStyle: TextStyle(color: Colors.white70),
            border: OutlineInputBorder()),
        validator: (value) {
          if (value == null || value.isEmpty) return 'Enter $label';
          return null;
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        iconTheme: IconThemeData(color: Color(0xFFD6223B)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text('Register', style: TextStyle(color: Color(0xFFD6223B))),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildTextField('Name', _nameController),
              _buildTextField('DOB (YYYY-MM-DD)', _dobController, keyboardType: TextInputType.datetime),
              _buildTextField('Phone', _phoneController, keyboardType: TextInputType.phone),
              _buildTextField('Email', _emailController, keyboardType: TextInputType.emailAddress),
              _buildTextField('Aadhar', _aadharController, keyboardType: TextInputType.number),
              _buildTextField('Address', _addressController),
              _buildTextField('Age', _ageController, keyboardType: TextInputType.number),
              _buildTextField('Password', _passwordController, obscureText: true),
              SizedBox(height: 20),
              if (_loading)
                CircularProgressIndicator(),
              if (_error.isNotEmpty)
                Text(_error, style: TextStyle(color: Colors.red)),
              if (_successMessage.isNotEmpty)
                Text(_successMessage, style: TextStyle(color: Colors.green)),
              SizedBox(height: 24),
              ElevatedButton(
                onPressed: _loading ? null : _submit,
                style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFD6223B),
                    minimumSize: Size.fromHeight(50),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
                child: Text('Register', style: TextStyle(color: Colors.black, fontSize: 18)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
