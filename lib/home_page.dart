import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  void _onButtonTap(BuildContext context, String feature) {
    // Handle navigation or feature actions here
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Clicked $feature')),
    );
  }

  Widget _buildFeatureButton(BuildContext context, IconData icon, String label) {
    return GestureDetector(
      onTap: () => _onButtonTap(context, label),
      child: Card(
        color: Colors.grey[900],
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 4,
        child: Container(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 48, color: Color(0xFFD6223B)),
              SizedBox(height: 12),
              Text(label, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final features = [
      {'icon': Icons.list_alt, 'label': 'Transactions'},
      {'icon': Icons.person, 'label': 'Profile'},
      {'icon': Icons.credit_card, 'label': 'Cards'},
      {'icon': Icons.account_balance_wallet, 'label': 'Balance'},
      {'icon': Icons.description, 'label': 'Statements'},
      {'icon': Icons.group_add, 'label': 'Beneficiaries'},
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text('Dashboard', style: TextStyle(color: Color(0xFFD6223B))),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: features.map((feature) =>
              _buildFeatureButton(context, feature['icon'] as IconData, feature['label'] as String))
              .toList(),
        ),
      ),
    );
  }
}
