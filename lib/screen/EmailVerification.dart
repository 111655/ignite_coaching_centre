import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../Utils.dart';
import 'LoginPage.dart';
import 'SignupPage.dart';


class EmailVerification extends StatefulWidget {
  const EmailVerification({super.key});

  @override
  State<EmailVerification> createState() => _EmailVerificationState();
}

class _EmailVerificationState extends State<EmailVerification> {

  bool isEmailVerified = true;
  bool canResendEmail = false;
  Timer? timer;
  @override
  void initState() {
    super.initState();
    isEmailVerified = FirebaseAuth.instance.currentUser!.emailVerified;
    if(!isEmailVerified){
      sendVerificationEmail();
      timer = Timer.periodic(Duration(seconds: 3),
            (_) => checkEmailVerification(),);
    }
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  Future checkEmailVerification() async{
    await FirebaseAuth.instance.currentUser!.reload();
    setState(() {
      isEmailVerified = FirebaseAuth.instance.currentUser!.emailVerified;
    });
    if(isEmailVerified)
    {
      Utils().toastMessage("Account is created");
      timer?.cancel();
    }
  }

  Future sendVerificationEmail() async {
    try {
      final user = FirebaseAuth.instance.currentUser!;
      await user.sendEmailVerification();

      setState(() => canResendEmail = false);
      await Future.delayed(Duration(seconds: 5));
      setState(() => canResendEmail = true);
    } catch(error){
      Utils().toastMessage(error.toString());
    }


  }
  @override
  Widget build(BuildContext context)  => isEmailVerified ?LoginPage()
      :Scaffold(
    body: SingleChildScrollView(
      child: Container(
        height: 700,
        width: double.infinity,
        decoration: BoxDecoration(
            gradient: LinearGradient(
                begin: Alignment.topCenter,
                colors: [
                  Colors.blue,
                  Colors.blueAccent,
                  Colors.blueGrey,
                ]
            )
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            SizedBox(height: 80,),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Center(
                child: Column(
                  children: <Widget>[
                    Text("Email", style: TextStyle(color: Colors.white,fontSize: 40,fontWeight: FontWeight.bold),),
                    SizedBox(height: 10,),
                    Text("Verification", style: TextStyle(color: Colors.white,fontSize: 30,fontWeight: FontWeight.bold),)
                  ],
                ),
              ),
            ),
            SizedBox(height: 20,),
            Expanded(child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(60),
                    topRight: Radius.circular(60)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(30),
                child: Column(
                  children: <Widget>[
                    SizedBox(height: 60,),
                    Container(
                      padding: EdgeInsets.all(25),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(25),
                          boxShadow: [BoxShadow(
                              color: Color.fromRGBO(20, 151, 255, 3),
                              blurRadius: 20,
                              offset: Offset(0, 0)
                          )]
                      ),
                      child: Text("A verification email has been sent to your email",
                        style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,),
                    ),
                    SizedBox(height: 40,),
                    ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,

                          maximumSize: Size.fromHeight(50),
                        ),
                        icon: Icon(Icons.email,size: 24,),
                        label: Text("ResentEmail", style: TextStyle(fontSize: 24),),
                        onPressed:canResendEmail ? sendVerificationEmail : null),
                    SizedBox(height: 30,),
                    TextButton(
                        style: ElevatedButton.styleFrom(
                          maximumSize: Size.fromHeight(50),
                        ),
                        child: Text("Cancel", style: TextStyle(fontSize: 24),),
                        onPressed: () {
                          setState(() {
                            timer?.cancel();
                            FirebaseAuth.instance.signOut();
                            Navigator.pop(context, MaterialPageRoute(builder: (context) => SignupPage()));
                          });

                        } )
                  ],
                ),
              ),
            )
            ),
          ],
        ),
      ),
    ),
  );
}
