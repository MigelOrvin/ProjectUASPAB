import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:music_player/common/widgets/button/buttonbasic.dart';
import 'package:music_player/maincore/config/assets/image.dart';
import 'package:music_player/maincore/config/assets/vector.dart';
import 'package:music_player/mainfile/firstLogin/pages/choose.dart';

class GetstartedScreen extends StatelessWidget {
  const GetstartedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 40),
            decoration: const BoxDecoration(
                image: DecorationImage(
                    fit: BoxFit.cover,
                    image: AssetImage(ImageLink.bgforstart))),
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
                  child: Container(
                    height: 300,
                    width: 500,
                    child: SvgPicture.asset(
                      VectorLink.logoSplash,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const Spacer(),
                const Text(
                  "Enjoy Listening To Music",
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontSize: 21),
                  textAlign: TextAlign.center,
                ),
                const Text(
                  "With SiMi",
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontSize: 21),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(
                  height: 150,
                ),
                Flexible(
                  child: BasicButton(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (BuildContext context) =>
                                    const ChooseMode()));
                      },
                      title: "Get Started"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
