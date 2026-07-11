import 'package:flutter/material.dart';
import 'package:flutter/services.dart';


class OTPVerification extends StatefulWidget {
  const OTPVerification({super.key});

  @override
  State<OTPVerification> createState() => _OTPVerificationState();
}

class _OTPVerificationState extends State<OTPVerification> {
  final _formKey = GlobalKey<FormState>();
  final OTPController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          height: 700,
          width: double.infinity,
          decoration: const BoxDecoration(
              gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  colors: [
                    Colors.deepOrange,
                    Colors.deepOrangeAccent,
                    Colors.orangeAccent,
                  ]
              )
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const SizedBox(height: 80,),
              const Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  children: <Widget>[
                    Text("OTP", style: TextStyle(color: Colors.white,
                        fontSize: 40,
                        fontWeight: FontWeight.bold),),
                    SizedBox(height: 10,),
                    Text("Verification", style: TextStyle(color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.bold),)
                  ],
                ),
              ),
              const SizedBox(height: 20,),
              Expanded(child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(60),
                      topRight: Radius.circular(60)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(30),
                  child: Column(
                    children: <Widget>[
                      const SizedBox(height: 40,),
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [const BoxShadow(
                                color: Color.fromRGBO(225, 95, 27, 3),
                                blurRadius: 20,
                                offset: Offset(0, 10)
                            )
                            ]
                        ),
                        child: const Text(
                          "A verification code has been sent",
                          style: TextStyle(fontSize: 20),
                          textAlign: TextAlign.center,),
                      ),
                      const SizedBox(height: 40,),

                      Form(
                        key: _formKey,
                        child: SizedBox(
                          height: 68,
                          width: 200,
                          child: TextFormField(
                            keyboardType: TextInputType.number,
                            textAlign: TextAlign.center,
                            controller: OTPController,
                            // style: Theme.of(context).textTheme.headline6,
                            decoration: InputDecoration(
                                hintText: 'Enter OTP'
                            ),
                            inputFormatters: [
                              LengthLimitingTextInputFormatter(6),
                              FilteringTextInputFormatter.digitsOnly,],
                            validator: (value){
                              if(value!.isEmpty){
                                return "enter OTP";
                              }
                              return null;
                            },
                          ),
                        ),
                      ),

                      const SizedBox(height: 25,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ElevatedButton(
                            onPressed: (){

                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.deepOrange,
                            ),
                            child : const Text("Resend",
                              style: TextStyle(fontSize: 24),),),
                          ElevatedButton(
                            onPressed: (){
                              if(_formKey.currentState!.validate()){
                                print(OTPController.text.toString());
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.deepOrange,
                            ),
                            child : const Text("Confirm",
                              style: TextStyle(fontSize: 24),),),
                        ],
                      ),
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
}

