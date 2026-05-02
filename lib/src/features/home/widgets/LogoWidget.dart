import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:newapp/gen/assets.gen.dart';

class Logowidget extends StatelessWidget {
  const Logowidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: SvgPicture.asset(Assets.icons.logo1,height: 24,width: 99,),
    );
  }
}