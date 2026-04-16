import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cài đặt')),
      body: ListView(
        children: const [
          ListTile(leading: Icon(Icons.dark_mode), title: Text('Chế độ tối')),
          ListTile(leading: Icon(Icons.notifications), title: Text('Thông báo')),
          ListTile(leading: Icon(Icons.language), title: Text('Ngôn ngữ')),
          Divider(),
          ListTile(leading: Icon(Icons.logout), title: Text('Đăng xuất')),
        ],
      ),
    );
  }
}