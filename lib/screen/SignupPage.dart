
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';


import '../HomeScreen.dart';
import '../RoundButton.dart';
import '../Utils.dart';
import 'EmailVerification.dart';



class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {

  bool loading = false;
  final _formKey = GlobalKey<FormState>();
  var _isObscured;
  final passwordController = TextEditingController();
  final emailController = TextEditingController();
   FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _isObscured = true;
  }
  @override
  void dispose() {
    // TODO: implement dispose
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          height: 845,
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
                child: Column(
                  children: <Widget>[
                    Row(
                      children: [
                        CircleAvatar(
                          radius:60,
                          backgroundColor: Colors.white,
                          backgroundImage: AssetImage("assets/splash.png"),
                        ),
                        SizedBox(width: 40,),
                        Column(
                          children: <Widget>[
                            Text("SignUp", style: TextStyle(color: Colors.white,fontSize: 40,fontWeight: FontWeight.bold),),
                            SizedBox(height: 10,),
                            Text("Welcome ", style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.bold),)
                          ],
                        ),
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
                                    controller: emailController,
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
                        RoundButton(
                          title: "SignUp",
                          loading: loading,
                          onTap: ()async{
                            if(_formKey.currentState!.validate()){
                              setState(() {
                                loading = true;
                              });
                               SignUpWithEmail();
                            }
                          },
                        ),

                        /*SizedBox(height: 10,),
                        InkWell(
                            onTap: (){
                              // googleLogin();
                            },
                            child: Container(
                                margin: EdgeInsets.symmetric(horizontal: 30),
                                height: 50,
                                decoration: BoxDecoration(
                                    color: Colors.blue,
                                    borderRadius: BorderRadius.circular(50)
                                ),
                                child: Row(
                                  mainAxisAlignment:MainAxisAlignment.center,
                                  children: [

                                    Text("  Sign Up With Google ", style: TextStyle(color: Colors.white,
                                        fontWeight: FontWeight.bold,fontSize: 18),),
                                  ],
                                ))),*/
                        SizedBox(height: 30,),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Center(child: Text("Already have an account?", style: TextStyle(color: Colors.grey,))),
                            TextButton(onPressed: (){
                              Navigator.pop(context);
                            }, child: Text('Login',style: TextStyle(
                                color: Colors.deepPurple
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
    );
  }
  void SignUpWithEmail(){
    _auth.createUserWithEmailAndPassword(
        email: emailController.text.toString(),
        password: passwordController.text.toString()).then((
        value) {
      setState(() {
        loading = false;
      });

      _auth.signInWithEmailAndPassword(
          email: emailController.text,
          password: passwordController.text.toString()).then((
          value) {
        Utils().toastMessage(value.user!.email.toString());
        Navigator.push(
            context, MaterialPageRoute(builder: (context) => EmailVerification()));
      }).onError((error, stackTrace) {
        Utils().toastMessage(error.toString());
        setState(() {
          loading = false;
        });
      });
    }).onError((error, stackTrace) {
      Utils().toastMessage(error.toString());
      setState(() {
        loading = false;
      });
    });
  }
  // googleLogin() async {
  //   GoogleSignIn _googleSignIn = GoogleSignIn();
  //   try {
  //     var result = await _googleSignIn.signIn();
  //     if (result == null) {
  //       print("null");
  //       return;
  //     }
  //     final userData = await result.authentication;
  //     final credential = GoogleAuthProvider.credential(
  //         accessToken: userData.accessToken, idToken: userData.idToken);
  //     var finalResult =
  //     await FirebaseAuth.instance.signInWithCredential(credential);
  //     if(finalResult != null){
  //
  //       Utils().toastMessage("Account is created");
  //
  //       var _Email = result.email.toString();
  //       var _userEmail = email().userEmail(_Email);
  //       final DocumentSnapshot userDoc = await FirebaseFirestore.instance
  //           .collection("Email_Verification")
  //           .doc(_userEmail).get();
  //       if(!userDoc.exists){
  //
  //         /* Navigator.push(context, MaterialPageRoute(builder: (context)
  //         =>OthersDetailForm(user_Email: _userEmail)));*/
  //       }
  //       else {
  //         var UserData = userDoc.get('Data');
  //         var _Roles = UserData['Roles'];
  //         Navigator.push(
  //             context, MaterialPageRoute(builder: (context) => Home(ID: 'arvind',)));
  //       }
  //     }
  //   } catch (error) {
  //   }
  // }
}
