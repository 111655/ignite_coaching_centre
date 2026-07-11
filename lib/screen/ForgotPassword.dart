import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../RoundButton.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {

  bool loading = false;
  final _formKey = GlobalKey<FormState>();
  final EmailController = TextEditingController();

  @override
  void dispose() {
    // TODO: implement dispose
    EmailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          height: 800,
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
              SizedBox(height: 60,),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Center(
                  child: Column(
                    children: <Widget>[
                      Text("Forgot", style: TextStyle(color: Colors.white,fontSize: 40,fontWeight: FontWeight.bold),),
                      SizedBox(height: 10,),
                      Text("Password", style: TextStyle(color: Colors.white,fontSize: 35,fontWeight: FontWeight.bold),)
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
                    padding: const EdgeInsets.all(25),
                    child: Column(
                      children: <Widget>[
                        SizedBox(height: 60,),
                        Container(
                          padding: EdgeInsets.all(25),
                          decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(30),
                              boxShadow: [BoxShadow(
                                  color: Color.fromRGBO(20, 151, 255, 3),
                                  blurRadius: 20,
                                  offset: Offset(0, 0)
                              )]
                          ),
                          child: Column(
                            children: [
                              Text("Receive an email to reset your password",
                                style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),
                                textAlign: TextAlign.center,),
                              SizedBox(height: 20,),
                              Form(
                                key: _formKey,
                                child: Container(
                                  decoration: BoxDecoration(
                                      border: Border(bottom: BorderSide(color: Colors.grey))
                                  ),
                                  child: TextFormField(
                                    keyboardType: TextInputType.emailAddress,
                                    controller: EmailController,
                                    decoration: InputDecoration(
                                        hintText: 'Email',
                                        prefixIcon: Icon(Icons.email,color: Colors.blue,),
                                        helperStyle: TextStyle(color: Colors.grey),
                                        border: InputBorder.none
                                    ),
                                    validator: (value){
                                      if(value!.isEmpty){
                                        return 'Enter Email';
                                      }
                                      return null;
                                    },
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 40,),

                        RoundButton(
                          title: "Reset Password",
                          loading: loading,
                          onTap: (){
                            if(_formKey.currentState!.validate()){
                              resetPassword();
                            }
                          },
                        ),
                      ],
                    ),
                  )
              ),
              )
            ],
          ),
        ),
      ),
    );
  }

  void resetPassword(){
    FirebaseAuth.instance.sendPasswordResetEmail(
        email: EmailController.text.trim());

  }
}
