import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:music_player/common/widgets/appbar/appbar.dart';
import 'package:music_player/common/widgets/button/buttonbasic.dart';
import 'package:music_player/maincore/config/assets/vector.dart';
import 'package:music_player/mainfile/auth/pages/signup.dart';

class SignInPage extends StatelessWidget {
  const SignInPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: _register(context),
      appBar: AppbarCommon(
        title: SvgPicture.asset(
          VectorLink.logoSplash,
          height: 160,
          width: 160,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 50, horizontal: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _loginText(),
            const SizedBox(
              height: 50,
            ),
            _emailField(context),
            const SizedBox(
              height: 20,
            ),
            _passField(context),
            const SizedBox(
              height: 20,
            ),
            BasicButton(
              onPressed: () {},
              title: "Sign In",
            )
          ],
        ),
      ),
    );
  }

  Widget _loginText() {
    return const Text(
      'Sign In',
      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
      textAlign: TextAlign.center,
    );
  }



  Widget _emailField(BuildContext context) {
    return TextField(
      decoration: const InputDecoration(hintText: "Your Email")
          .applyDefaults(Theme.of(context).inputDecorationTheme),
    );
  }

  Widget _passField(BuildContext context) {
    return TextField(
      decoration: const InputDecoration(hintText: "Password")
          .applyDefaults(Theme.of(context).inputDecorationTheme),
    );
  }

  Widget _register(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 30),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "Don't have an Account?",
            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
          ),
          TextButton(onPressed: () {
             Navigator.pushReplacement(context, MaterialPageRoute(builder: (BuildContext context)=> const SignUpPage()));
                              
          }, child: const Text("Register"))
        ],
      ),
    );
  }
}
