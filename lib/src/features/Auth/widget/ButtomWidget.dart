import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:newapp/src/core/color/Appcolors.dart';

class ButtomWidget extends StatelessWidget {
  final String text;
  final String email;

  const ButtomWidget({
    super.key,
    required this.text,
    required this.email,
  });

  Future<void> saveUser(String email) async {
    final box = GetStorage();
    await box.write('email', email);
    await box.write('isLogged', true);
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        await saveUser(email);
        Navigator.pushReplacementNamed(context, '/home');
      },
      child: Center(
        child: Container(
          height: 50,
          width: 150,
          decoration: BoxDecoration(
            color: Appcolors.black,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Center(
            child: Text(
              text,
              style: TextStyle(color: Appcolors.white, fontSize: 18),
            ),
          ),
        ),
      ),
    );
  }
}