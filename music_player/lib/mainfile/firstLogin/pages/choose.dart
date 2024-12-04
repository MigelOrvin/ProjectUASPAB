import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:music_player/common/auto.dart/dark_mode.dart';
import 'package:music_player/common/widgets/button/buttonbasic.dart';
import 'package:music_player/maincore/config/assets/image.dart';
import 'package:music_player/maincore/config/assets/vector.dart';
import 'package:music_player/mainfile/auth/pages/signup_signin.dart';
import 'package:music_player/mainfile/firstLogin/algorithm/theme_choose.dart';

class ChooseMode extends StatelessWidget {
  const ChooseMode({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 40),
            width: double.infinity,
            decoration: const BoxDecoration(
                image: DecorationImage(
                    fit: BoxFit.cover,
                    image: AssetImage(ImageLink.bgforchoose))),
          ),
          Container(
            color: Colors.black.withOpacity(0),
          ),
          Padding(
            padding: const EdgeInsets.all(40),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topCenter,
                  child:
                      Container(
                        height:250,
                        width: 500,
                        child: SvgPicture.asset(VectorLink.logoSplash, width: double.infinity, fit: BoxFit.cover,)),
                ),
                const Spacer(),
                Text(
                  "Choose Mode",
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: context.isDarkMode? const Color.fromARGB(255, 255, 255, 255): const Color.fromARGB(255, 255, 255, 255),
                      fontSize: 21),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(
                  height: 40,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Column(
                      children: [
                        GestureDetector(
                          onTap: () {
                            context
                                .read<ThemeLogic>()
                                .updateTheme(ThemeMode.dark);
                          },
                          child: ClipOval(
                            child: BackdropFilter(
                              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                              child: Container(
                                height: 70,
                                width: 70,
                                decoration: BoxDecoration(
                                    color: const Color(0xff30393C)
                                        .withOpacity(0.5),
                                    shape: BoxShape.circle),
                                child: SvgPicture.asset(
                                  VectorLink.moon,
                                  fit: BoxFit.none,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 16,
                        ),
                        Text(
                          "Dark Mode",
                          style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                              color: Colors.white,
                              backgroundColor: context.isDarkMode?  Colors.grey.withOpacity(0.6):Colors.transparent,),
                              
                        )
                      ],
                    ),
                    const SizedBox(
                      width: 40,
                    ),
                    Column(
                      children: [
                        GestureDetector(
                          onTap: () {
                            context
                                .read<ThemeLogic>()
                                .updateTheme(ThemeMode.light);
                          },
                          child: ClipOval(
                            child: BackdropFilter(
                              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                              child: Container(
                                height: 70,
                                width: 70,
                                decoration: BoxDecoration(
                                    color: const Color(0xff30393C)
                                        .withOpacity(0.5),
                                    shape: BoxShape.circle),
                                child: SvgPicture.asset(
                                  VectorLink.sun,
                                  fit: BoxFit.none,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 16,
                        ),
                        Text(
                          "Light Mode",
                          style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                              color: Colors.white,
                              backgroundColor: context.isDarkMode? Colors.transparent: Colors.grey.withOpacity(0.6),
                              ),
                        )
                      ],
                    ),
                  ],
                ),
                const SizedBox(
                  height: 100,
                ),
                Flexible(
                  child: BasicButton(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (BuildContext context) =>
                                    const SignupSignin()));
                      },
                      title: "Continue"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
