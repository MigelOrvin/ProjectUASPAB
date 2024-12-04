
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:music_player/common/auto.dart/dark_mode.dart';
import 'package:music_player/common/widgets/appbar/appbar.dart';
import 'package:music_player/common/widgets/button/buttonbasic.dart';
import 'package:music_player/maincore/config/assets/image.dart';
import 'package:music_player/maincore/config/assets/vector.dart';
import 'package:music_player/maincore/config/theme/app_colors.dart';
import 'package:music_player/mainfile/auth/pages/signin.dart';
import 'package:music_player/mainfile/auth/pages/signup.dart';

class SignupSignin extends StatelessWidget {
  const SignupSignin({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const AppbarCommon(),
          Align(
            alignment: Alignment.topRight,
            child: SvgPicture.asset(VectorLink.top),
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: SvgPicture.asset(VectorLink.bot),
          ),
          Align(
            alignment: Alignment.bottomLeft,
            child: Image.asset(
              ImageLink.authImg,
            ),
          ),
          Align(
              alignment: Alignment.center,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                        height: 150,
                        width: 500,
                        child: SvgPicture.asset(
                          VectorLink.logoSplash,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        )),
                    const Text(
                      "Enjoy Listening To Music",
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                    const SizedBox(
                      height: 21,
                    ),
                    const Text(
                      "SiMiplay adalah layanan pemutaran musik yang menyediakan pengalaman terbaik untuk anda",
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 13,
                        color: AppColors.grey,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    Row(
                      children: [
                        Expanded(
                          flex: 1,
                          child:
                              BasicButton(onPressed: () {
                                Navigator.push(context, MaterialPageRoute(builder: (BuildContext context)=> const SignUpPage()));
                              }, title: "Register"),
                        ),
                        const SizedBox(
                          width: 20,
                        ),
                        Expanded(
                          child: TextButton(
                              onPressed: () {
                                 Navigator.push(context, MaterialPageRoute(builder: (BuildContext context)=> const SignInPage()));
                              
                              },
                              child: Text(
                                "Sign In",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                    color: context.isDarkMode
                                        ? Colors.white
                                        : Colors.black),
                              )),
                        )
                      ],
                    )
                  ],
                ),
              )),
        ],
      ),
    );
  }
}
