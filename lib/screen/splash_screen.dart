import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../splashService.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

   SplashServices splashScreen = SplashServices();

  @override

  void initState() {
    // TODO: implement initState
    super.initState();
    splashScreen.isLogin(context);
  }
  @override
  Widget build(BuildContext context) {
    return
      Container(
        width: double.infinity,
        decoration: BoxDecoration(
        gradient: SweepGradient(
        center: Alignment.topCenter,
        startAngle: 0.2,
        endAngle: 3.14,
        colors: [Colors.blue, Colors.purple,],
        stops: [0.2, 0.6],
    ),
        ),
        child:
        Center(
            child:Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 120,
                  backgroundColor: Colors.white,
                  backgroundImage: AssetImage('assets/ignite_logo.png'),
                ).animate().slideY(duration: Duration(seconds: 2)),

                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("I",
                        style: TextStyle(fontSize: 50,color: Colors.white,fontWeight: FontWeight.bold,
                            fontFamily: 'font_1',decoration: TextDecoration.none),).animate().scaleX(curve: Curves.easeIn,duration: Duration(seconds: 2)),
                      Text("g",
                        style: TextStyle(fontSize: 50,color: Colors.white,fontWeight: FontWeight.bold,
                            fontFamily: 'font_1',decoration: TextDecoration.none),).animate().slideY(delay:Duration(milliseconds: 700) ,curve: Curves.easeIn,duration: Duration(seconds: 2)),
                      Text("n",
                        style: TextStyle(fontSize: 50,color: Colors.white,fontWeight: FontWeight.bold,
                            fontFamily: 'font_1',decoration: TextDecoration.none),).animate().slideY(curve: Curves.bounceInOut,duration: Duration(seconds: 2)),
                      Text("i",
                        style: TextStyle(fontSize: 50,color: Colors.white,fontWeight: FontWeight.bold,
                            fontFamily: 'font_1',decoration: TextDecoration.none),).animate().slideX(curve: Curves.easeIn,duration: Duration(seconds: 2)),
                      Text("t",
                        style: TextStyle(fontSize: 50,color: Colors.white,fontWeight: FontWeight.bold,
                            fontFamily: 'font_1',decoration: TextDecoration.none),).animate().scaleXY(curve: Curves.easeIn,duration: Duration(seconds: 2)),
                      Text("e ",
                        style: TextStyle(fontSize: 50,color: Colors.white,fontWeight: FontWeight.bold,
                            fontFamily: 'font_1',decoration: TextDecoration.none),).animate().slideY(curve: Curves.easeInCubic,duration: Duration(seconds: 2)),
                      Text("C",
                        style: TextStyle(fontSize: 50,color: Colors.white,fontWeight: FontWeight.bold,
                            fontFamily: 'font_1',decoration: TextDecoration.none),).animate().slideY(curve: Curves.easeInOutSine,duration: Duration(seconds: 2)),
                      Text("o",
                        style: TextStyle(fontSize: 50,color: Colors.white,fontWeight: FontWeight.bold,
                            fontFamily: 'font_1',decoration: TextDecoration.none),).animate().slideY(curve: Curves.bounceInOut,duration: Duration(seconds: 2)),
                      Text("a",
                        style: TextStyle(fontSize: 50,color: Colors.white,fontWeight: FontWeight.bold,
                            fontFamily: 'font_1',decoration: TextDecoration.none),).animate().slideY(delay:Duration(milliseconds: 700) ,curve: Curves.easeIn,duration: Duration(seconds: 2)),
                      Text("c",
                        style: TextStyle(fontSize: 50,color: Colors.white,fontWeight: FontWeight.bold,
                            fontFamily: 'font_1',decoration: TextDecoration.none),).animate().scaleX(curve: Curves.easeIn,duration: Duration(seconds: 2)),
                      Text("h",
                        style: TextStyle(fontSize: 50,color: Colors.white,fontWeight: FontWeight.bold,
                            fontFamily: 'font_1',decoration: TextDecoration.none),).animate().scaleX(curve: Curves.bounceInOut,duration: Duration(seconds: 2)),
                      Text("i",
                        style: TextStyle(fontSize: 50,color: Colors.white,fontWeight: FontWeight.bold,
                            fontFamily: 'font_1',decoration: TextDecoration.none),).animate().scaleX(curve: Curves.easeInCubic,duration: Duration(seconds: 2)),
                      Text("n",
                        style: TextStyle(fontSize: 50,color: Colors.white,fontWeight: FontWeight.bold,
                            fontFamily: 'font_1',decoration: TextDecoration.none),).animate().scaleX(curve: Curves.easeIn,duration: Duration(seconds: 2)),
                      Text("g",
                        style: TextStyle(fontSize: 50,color: Colors.white,fontWeight: FontWeight.bold,
                            fontFamily: 'font_1',decoration: TextDecoration.none),).animate().scaleX(curve: Curves.bounceOut,duration: Duration(seconds: 2)),
                     ],
                  ),
                ),
                SizedBox(
                  height: 30,
                ),
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("C",
                        style: TextStyle(fontSize: 50,color: Colors.white,fontWeight: FontWeight.bold,
                            fontFamily: 'font_1',decoration: TextDecoration.none),).animate().scaleX(curve: Curves.easeIn,duration: Duration(seconds: 2)),
                      Text("e",
                        style: TextStyle(fontSize: 50,color: Colors.white,fontWeight: FontWeight.bold,
                            fontFamily: 'font_1',decoration: TextDecoration.none),).animate().scaleX(curve: Curves.bounceOut,duration: Duration(seconds: 2)),
                      Text("n",
                        style: TextStyle(fontSize: 50,color: Colors.white,fontWeight: FontWeight.bold,
                            fontFamily: 'font_1',decoration: TextDecoration.none),).animate().scaleX(curve: Curves.easeIn,duration: Duration(seconds: 2)),
                      Text("t",
                        style: TextStyle(fontSize: 50,color: Colors.white,fontWeight: FontWeight.bold,
                            fontFamily: 'font_1',decoration: TextDecoration.none),).animate().scaleX(curve: Curves.bounceOut,duration: Duration(seconds: 2)),
                      Text("r",
                        style: TextStyle(fontSize: 50,color: Colors.white,fontWeight: FontWeight.bold,
                            fontFamily: 'font_1',decoration: TextDecoration.none),).animate().scaleX(curve: Curves.easeIn,duration: Duration(seconds: 2)),
                      Text("e",
                        style: TextStyle(fontSize: 50,color: Colors.white,fontWeight: FontWeight.bold,
                            fontFamily: 'font_1',decoration: TextDecoration.none),).animate().scaleX(curve: Curves.bounceOut,duration: Duration(seconds: 2)),

                    ],
                  ),
                )
              ],
            )
        ),
      );
  }
}
