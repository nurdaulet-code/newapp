import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get_storage/get_storage.dart';
import 'package:newapp/gen/assets.gen.dart';
import 'package:newapp/src/core/color/Appcolors.dart';
import 'package:newapp/src/features/Auth/widget/ButtomWidget.dart';
import 'package:newapp/src/features/Auth/widget/CustomWidget.dart';


class Authscreens extends StatefulWidget {
  const Authscreens({super.key});

  @override
  State<Authscreens> createState() => _AuthscreensState();
}

class _AuthscreensState extends State<Authscreens> {
  Future<void> saveUser ( String email, String password) async {
    final box = GetStorage();
    await box.write('email', email);
    await box.write('password', password);
  }
final TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
      padding:  EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
        Padding(
          padding:  EdgeInsets.only(top: 125),
          child: SvgPicture.asset(Assets.icons.logo,height: 135,width: 95,),
        ),
        SizedBox(height: 46,),
       CustomWidget(
         hintText: "Email",
        controller: emailController),
        SizedBox(height: 30),
        CustomWidget(
          hintText: "Password", controller: TextEditingController(),obscureText: true,),
          SizedBox(height: 40),
          ButtomWidget(
            email: emailController.text,  
            text: "Sign Up",
          ),
          SizedBox(height: 35),
         Row(
  children: [
    Expanded(
      child: Divider(
        color: Appcolors.black,
        thickness: 1,
      ),
    ),
    Padding(
      padding:  EdgeInsets.symmetric(horizontal: 10),
      child: Text(
        'or sign in with',
        style: TextStyle(
          color: Appcolors.black,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
    ),
    Expanded(
      child: Divider(
        color: Appcolors.black,
        thickness: 1,
      ),
    ),
  ],
),
SizedBox(height: 35),
Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    SvgPicture.asset(Assets.icons.sms,width: 43,height: 40,),
    SizedBox(width: 20),
    SvgPicture.asset(Assets.icons.google,width: 43,height: 40,),
    SizedBox(width: 20),
    SvgPicture.asset(Assets.icons.fakebooc,width: 43,height: 40,),
    SizedBox(width: 20),
    SvgPicture.asset(Assets.icons.twitter,width: 43,height: 40,),
    SizedBox(width: 20),
    SvgPicture.asset(Assets.icons.apple,width: 43,height: 40,),
  ],
)
             ],
      ),
    ),
    );
  }
}

