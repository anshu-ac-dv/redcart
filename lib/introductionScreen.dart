import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:lottie/lottie.dart';
import 'package:redcart/loginSystem/loginScreen.dart';

class Introductionscreen extends StatefulWidget {
  const Introductionscreen({super.key});

  @override
  State<Introductionscreen> createState() => _IntroductionscreenState();
}

class _IntroductionscreenState extends State<Introductionscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IntroductionScreen(
        showSkipButton: true,
        skip: Text("Skip"),
        next: Icon(Icons.arrow_forward_rounded),
        done: Text(
          "Done",
          style: TextStyle(
            fontWeight: FontWeight.w600,
            backgroundColor: Colors.red,
            color: Colors.white,
          ),
        ),
        dotsDecorator: DotsDecorator(
          color: Colors.grey,
          activeColor: Colors.black,
        ),
        onDone: () {
          Navigator.push(
            (context),
            MaterialPageRoute(builder: (context) => Loginscreen()),
          );
        },
        pages: getPages(),
      ),
    );
  }

  List<PageViewModel>? getPages() {
    return [
      PageViewModel(
        title: "Title of custom body page",
        bodyWidget: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Text("Click on "),
            Icon(Icons.edit),
            Text(" to edit a post"),
          ],
        ),
        //image: Center(child: ),
      ),
    ];
  }
}
