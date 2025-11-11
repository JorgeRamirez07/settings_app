import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _darkmode = false;
  String _language = "es";
  double _fontSize = 16.0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
      SwitchListTile(
        title: Text('Dark Mode'),
        value: _darkmode, 
        onChanged: (darkMode){
          setState(() => _darkmode = darkMode); 
            
          }),
          DropdownButtonFormField(
            value: _language,
            items: [
              DropdownMenuItem(value: 'es', child: Text('Spanish'),),
              DropdownMenuItem(value: 'en', child: Text('English'),),
              DropdownMenuItem(value: 'fr', child: Text('French'),),
            ],
             onChanged: (language){
              setState(() => _language = language ?? 'es');
             },
          ),
        ],
        );
  }
}
