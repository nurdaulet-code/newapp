import 'package:flutter/material.dart';
import 'package:newapp/src/core/color/Appcolors.dart';
import 'package:newapp/src/core/router/settings_ruter.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Settings"),
      ),
      body: ListView(
        children: [

          // 🔹 Account
          ListTile(
            leading:  Icon(Icons.person_outline),
            title:  Text("Account"),
            trailing:  Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              Navigator.pushNamed(
                context,
                SettingsRouter.account,
              );
            },
          ),
          SwitchListTile(
            secondary:  Icon(Icons.notifications_none),
            title:  Text("Push Notifications"),
            value: true,
            onChanged: (value) {
            },
          ),
          ListTile(
            leading:  Icon(Icons.description_outlined),
            title:  Text("Terms & Conditions"),
            trailing:  Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {},
          ),
          ListTile(
            leading:  Icon(Icons.info_outline),
            title:  Text("About"),
            trailing:  Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {},
          ),

          ListTile(
            leading:  Icon(Icons.logout, color: Appcolors.red),
            title:   Text(
              "Log Out",
              style: TextStyle(color: Appcolors.red),
            ),
            onTap: () {
            
            },
          ),
        ],
      ),
    );
  }
}