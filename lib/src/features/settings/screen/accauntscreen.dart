import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text("Account"),
      ),
      body:  Column(
    children: [
      GetStorage().read("email") != null
          ? ListTile(
              leading:  Icon(Icons.email_outlined),
              title:  Text(GetStorage().read("email")),
            )
          : Container(),
    ],
      )
      );
    
  }
}