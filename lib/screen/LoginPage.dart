import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../HomeScreen.dart';
import '../RoundButton.dart';
import '../Utils.dart';
import 'EmailVerification.dart';
import 'ForgotPassword.dart';
import 'OthersDetailForm.dart';
import 'SignupPage.dart';



class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  bool loading = false;
  final _formKey = GlobalKey<FormState>();
  var Role;
  var _isObscured;
  final passwordController = TextEditingController();
  final EmailController = TextEditingController();

  @override
  void dispose() {
    // TODO: implement dispose
    EmailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _isObscured = true;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        SystemNavigator.pop();
        return true;
      },
      child: Scaffold(
        body: SingleChildScrollView(
          child: Container(
            height: 755,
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
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius:60,
                        backgroundColor: Colors.white,
                        backgroundImage: AssetImage("assets/splash.png"),
                      ),
                      SizedBox(width: 40,),
                      Column(
                        children: <Widget>[
                          Text("Login", style: TextStyle(color: Colors.white,fontSize: 40,fontWeight: FontWeight.bold),),
                          SizedBox(height: 10,),
                          Text("Welcome Back", style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.bold),)
                        ],
                      ),
                    ],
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
                            child: Form(
                              key: _formKey,
                              child: Column(
                                children: <Widget>[

                                  Container(
                                    decoration: BoxDecoration(
                                        border: Border(bottom: BorderSide(color: Colors.grey))
                                    ),
                                    child: TextFormField(
                                      keyboardType: TextInputType.emailAddress,
                                      controller: EmailController,
                                      decoration: InputDecoration(
                                          hintText: "Email",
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

                                  Container(
                                    decoration: BoxDecoration(
                                        border: Border(bottom: BorderSide(color: Colors.grey))
                                    ),
                                    child: TextFormField(
                                      keyboardType: TextInputType.text,
                                      controller: passwordController,
                                      obscureText: _isObscured,
                                      decoration: InputDecoration(
                                          hintText: "Password",
                                          prefixIcon: Icon(Icons.lock,color: Colors.blue,),
                                          helperStyle: TextStyle(color: Colors.grey),
                                          border: InputBorder.none,
                                          suffixIcon: IconButton(
                                            icon: _isObscured ? const Icon(Icons.visibility) : const Icon(Icons.visibility_off) ,
                                            onPressed: (){
                                              setState(() {
                                                _isObscured =! _isObscured;
                                              });
                                            },
                                          )
                                      ),
                                      validator: (value){
                                        if(value!.isEmpty){
                                          return 'Enter password';
                                        }
                                        return null;
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 40,),
                          InkWell(
                              onTap: (){
                                Navigator.push(context, MaterialPageRoute(builder: (context)
                                => ForgotPassword()));
                              },
                              child: Text("Forgot Password?", style: TextStyle(color: Colors.deepPurple),)),
                          SizedBox(height: 20,),

                          RoundButton(
                            title: "Login",
                            loading: loading,
                            onTap: ()async{
                              if(_formKey.currentState!.validate()){
                                setState(() {
                                  loading =true;
                                });
                                login();
                              }
                            },
                          ),

                           SizedBox(height: 20,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Center(child: Text("Don't have an account?", style: TextStyle(color: Colors.grey,))),

                              TextButton(onPressed: (){
                                // print("22");
                                Navigator.push(context, MaterialPageRoute(builder: (context)
                                => SignupPage()));
                              }, child: Text("Sign up",style: TextStyle(
                                  color: Colors.blueAccent
                              ),))
                            ],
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
      ),
    );
  }
  void login() async{
    try {
      await FirebaseAuth.instance
          .signInWithEmailAndPassword(
          email: EmailController.text.toString(),
          password: passwordController.text.toString())
          .then((value) async {
        if (value.user!.emailVerified) {
          Utils().toastMessage("Login Successful");
          var _Email = EmailController.text.toString();
          var _userEmail = email().userEmail(_Email);
          final DocumentSnapshot userDoc = await FirebaseFirestore.instance
              .collection("Email_Verification")
              .doc(_userEmail)
              .get();
          if (!userDoc.exists) {
            setState(() {
              loading = false;
            });
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) =>
                        OthersDetailForm(user_Email: _Email)));
          } else {
            String Check_User_Roles = "";
            var UserData = userDoc.get('Data');
            var _Roles = UserData['Roles'];

            if(_Roles == "Admin"  || _Roles == "Teacher")
            {
              Check_User_Roles = "Faculty";
            }
            else if(_Roles == "Students")
            {
              Check_User_Roles = "Student_Data";
            }
            else if(_Roles == "Others")
            {
              Check_User_Roles = "Others_Person";
            }
            else if(_Roles == "Past_Student")
            {
              Check_User_Roles = "Past_Student";
            }

            final DocumentSnapshot Current_User_Data = await FirebaseFirestore.instance
                .collection(Check_User_Roles)
                .doc(_userEmail)
                .get();

            var User_Data = Current_User_Data.get('Data');
            setState(() {
              loading = false;
            });
            Navigator.push(
                context, MaterialPageRoute(builder: (context) => Home(user_data: User_Data,)));
          }
        } else {
          Utils().toastMessage("Please verify your email");
          setState(() {
            loading = false;
          });
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => EmailVerification()));
        }
      });
    }on FirebaseAuthException catch(error){
      Utils().toastMessage(error.message!.trim());
      setState(() {
        loading = false;
      });
    }
  }
}
