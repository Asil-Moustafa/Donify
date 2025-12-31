import 'package:flutter/material.dart';

class DonifyDrawer extends StatelessWidget {
  const DonifyDrawer({
    super.key,
    required this.isDarkMode,
    this.onThemeChanged,
  });
  final bool isDarkMode;
  final ValueChanged<bool>? onThemeChanged;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Color.fromARGB(255, 46, 73, 224)),
            child: Text(
              'Donify Menu',
              style: TextStyle(color: Colors.white, fontSize: 24),
            ),
          ),
          ListTile(
            leading: Icon(Icons.contact_mail),
            title: Text('Contact Us'),
            onTap: () {
              Navigator.pop(context);
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text('Contact Us'),
                  content: Text(
                    'Email: support@donify.org\nPhone: +961 71221343',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text('Close'),
                    ),
                  ],
                ),
              );
            },
          ),
          Divider(),
          SwitchListTile(
            secondary: Icon(Icons.brightness_6),
            title: Text('Dark Mode'),
            value: isDarkMode,
            onChanged: onThemeChanged,
          ),
        ],
      ),
    );
  }
}
