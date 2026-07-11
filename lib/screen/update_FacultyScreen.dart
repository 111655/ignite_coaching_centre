import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../Utils.dart';

class update_faculty_screen extends StatefulWidget {
  Map Data;
  update_faculty_screen({required this.Data ,super.key});

  @override
  State<update_faculty_screen> createState() => _update_faculty_screenState(Data);
}

class _update_faculty_screenState extends State<update_faculty_screen> {

  String Name = "";
  String Qualification ="";
  String About ="";
  Map UserData;
  bool loading = false;

  _update_faculty_screenState(this.UserData){
      Name = UserData["Name"];
      Qualification = UserData["Qualification"];
      About = UserData["About"];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Faculty"),
        titleTextStyle: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 25),
        centerTitle: true,
        backgroundColor: Colors.blue,
        actions: [
          TextButton(
              onPressed: (){
                    Submit();
              }, child: Text("Save",style: TextStyle(color: Colors.black,fontSize: 18,fontWeight: FontWeight.bold),),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Container(
          child: Column(
            children: [
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(top: 20,left: 20,right: 20,bottom: 20),
                  child: Container(
                    height: 200,
                    width: 180,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.blue,
                          offset: Offset(0, 10),
                          blurRadius: 20,
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.perm_identity,
                      size: 80,
                      color: Colors.lightBlueAccent,
                    ),
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.only(left: 35,right: 35),
                child: Container(
                  height: 80,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue,
                        offset: Offset(0, 10),
                        blurRadius: 20,
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(top: 10,left: 30,right: 30,bottom: 8),
                    child: TextFormField(
                      initialValue: UserData["Name"],
                      onChanged: (value) {
                        Name = value;
                      },
                      maxLines: 1,
                      keyboardType: TextInputType.name,
                      style: TextStyle(
                          fontSize: 22, color: Colors.black),
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        label: Text(
                          "Name",
                          style: TextStyle(
                              color: Colors.blue, fontSize: 18),
                        ),
                        //border: InputBorder.none,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Padding(
                padding: const EdgeInsets.only(top: 10,left: 20,right: 20,bottom: 10),
                child: Container(
                  height: 150,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue,
                        offset: Offset(0, 10),
                        blurRadius: 20,
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(top: 10,left: 30,right: 30,bottom: 5),
                    child: TextFormField(
                      initialValue: UserData["Qualification"],
                      onChanged: (value) {
                        Qualification = value;
                      },
                      expands: true,
                      maxLines: null,

                      keyboardType: TextInputType.multiline,
                      style: TextStyle(
                          fontSize: 20, color: Colors.black),
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        label: Text(
                          "Qualification",
                          style: TextStyle(
                              color: Colors.blue, fontSize: 18),
                        ),
                        //border: InputBorder.none,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 10,right: 10,bottom: 20),
                child: Container(
                  height: 250,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue,
                        offset: Offset(0, 10),
                        blurRadius: 20,
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(top: 10,left: 30,right: 30,bottom: 10),
                    child: TextFormField(
                      initialValue: UserData["About"],
                      onChanged: (value) {
                        About = value;
                      },
                      expands: true,
                      maxLines: null,
                      keyboardType: TextInputType.multiline,
                      style: TextStyle(
                          fontSize: 15, color: Colors.black),
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        label: Text(
                          "About Yourself",
                          style: TextStyle(
                              color: Colors.blue, fontSize: 18),
                        ),
                        //border: InputBorder.none,
                      ),

                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 10,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void Submit() async {
    var user_email = email().userEmail(UserData["Email"]);
    var Roles;
    if(UserData["Roles"] == "Admin" ){
      Roles = "Admin";
    }
    else{
      Roles = "Teacher";
    }
    Map Faculty_Data = {
      'Roles': Roles,
      'Name': Name,
      'Email': UserData["Email"],
      'Qualification': Qualification,
      'About': About,
      'Device_Token':UserData["Device_Token"],
      'img_url':UserData["img_url"],
      'Date': UserData["Date"],
    };
    Map Data = {
      'Roles': Roles,
      'Name':Name,
      'Email': UserData["Email"],
      'Date': UserData['Date'],
      'img_url':UserData["img_url"],
    };
    CollectionReference ref = FirebaseFirestore.instance.collection(
      "Email_Verification",
    );
    await ref
        .doc(user_email)
        .set({'Data': Data})
        .then((value) async {
      CollectionReference ref = FirebaseFirestore.instance.collection(
        "Faculty",
      );
      await ref.doc(user_email).set({'Data': Faculty_Data}).then((value) {
        Utils().toastMessage("Done");
        setState(() {
          loading = false;
        });
        Navigator.pop(context);
      });
    })
        .onError((error, stackTrace) {
      Utils().toastMessage(error.toString());
      setState(() {
        loading = false;
      });
    });
  }

}
