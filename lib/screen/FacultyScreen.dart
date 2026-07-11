import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:ignite_android/screen/update_FacultyScreen.dart';
import '../Utils.dart';

class faculty_screen extends StatefulWidget {
  Map User_Data;

  faculty_screen({required this.User_Data, super.key});

  @override
  State<faculty_screen> createState() => _faculty_screenState(User_Data);
}

class _faculty_screenState extends State<faculty_screen> {

  final _formKey = GlobalKey<FormState>();
  final Name_Controller = TextEditingController();
  final Email_Controller = TextEditingController();
  final Confirm_Controller = TextEditingController();
  bool loading = false;
  Map? data;
  String role = "";
  String Email = "";
  var _firestore;

  _faculty_screenState(this.data) {
    role = data!["Roles"].toString();
    Email = data!["Email"].toString();
    var firestoreDB =
        FirebaseFirestore.instance.collection("Faculty").snapshots();
    _firestore = firestoreDB;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
          role == "Admin"
              ? AppBar(
                title: Text("Faculty"),
                titleTextStyle: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 25,
                ),
                centerTitle: true,
                backgroundColor: Colors.blue,
                actions: [
                  IconButton(
                    onPressed: () {
                      showDialog<void>(
                        context: context,
                        barrierDismissible: false,
                        // User must tap a button to close
                        builder: (BuildContext context) {
                          return AlertDialog(
                            title: const Text('Enter Details'),
                            content: SingleChildScrollView(
                              child: ListBody(
                                children: <Widget>[
                                  TextFormField(
                                    controller: Name_Controller,
                                    keyboardType: TextInputType.name,
                                    decoration: const InputDecoration(
                                      hintText: 'Name',
                                    ),
                                  ),
                                  TextFormField(
                                    controller: Email_Controller,
                                    keyboardType: TextInputType.emailAddress,
                                    decoration: const InputDecoration(
                                      hintText: 'Email',
                                    ),
                                  ),
                                  // Add more TextFormField widgets as needed
                                ],
                              ),
                            ),
                            actions: <Widget>[
                              TextButton(
                                child: const Text('Cancel'),
                                onPressed: () {
                                  Navigator.of(
                                    context,
                                  ).pop(); // Dismiss the dialog
                                },
                              ),
                              loading
                                  ? CircularProgressIndicator(
                                    color: Colors.purple,
                                  )
                                  : TextButton(
                                    child: const Text('Submit'),
                                    onPressed: () {
                                      setState(() {
                                        loading = true;
                                        Submit();
                                      });
                                    },
                                  ),
                              //Navigator.push(context, MaterialPageRoute(builder: (BuildContext) => add_faculty_screen()));
                            ],
                          );
                        },
                      );
                    }, //mmmm
                    icon: Icon(Icons.add),
                  ),
                ],
              )
              : AppBar(
                title: Text("Faculty"),
                titleTextStyle: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 25,
                ),
                centerTitle: true,
                backgroundColor: Colors.blue,
              ),
      body: BodyContainer(context),
    );
  }

  void Submit() async {
    var User_Email = Email_Controller.text.toString();
    var user_email = email().userEmail(User_Email);
    String currentDateTime = DateTime.now().toString();
    Map Faculty_Data = {
      'Roles': "Teacher",
      'Name': Name_Controller.text.toString(),
      'Email': Email_Controller.text.toString(),
      'Date': currentDateTime,
      'Qualification': "Qualification",
      'About': "About",
      'Device_Token':"",
      'img_url':"",
    };
    Map Data = {
      'Roles': "Teacher",
      'Name': Name_Controller.text.toString(),
      'Email': Email_Controller.text.toString(),
      'Date': currentDateTime,
      'img_url':"",
    };
    CollectionReference ref = FirebaseFirestore.instance.collection(
      "Email_Verification",
    );
    await ref
        .doc(user_email)
        .set({'Data': Data,})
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

  Widget BodyContainer(BuildContext context2) {
    return Container(
      decoration: BoxDecoration(color: Colors.white),
      child: StreamBuilder(
        stream: _firestore,
        builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
          if (!snapshot.hasData)
            return Center(
              child: Container(
                height: 100,
                width: 100,
                child: CircularProgressIndicator(),
              ),
            );
          return ListView.builder(
            itemCount: snapshot.data?.docs.length,
            itemBuilder: (context, int index) {
              return Padding(
                padding: const EdgeInsets.only(top: 15, left: 10, right: 10),
                child: SingleChildScrollView(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: BoxBorder.all(color: Colors.blue, width: 2),
                    ),
                    child: Column(
                      children: [
                        Email == snapshot.data?.docs[index]['Data']['Email'] ? Padding(
                          padding: const EdgeInsets.only(left: 250),
                          child: IconButton(
                              onPressed: (){
                                Navigator.push(context, MaterialPageRoute(builder: (BuildContext) => update_faculty_screen(Data: snapshot.data?.docs[index]['Data'],)));
                              },
                              icon: Icon(Icons.edit,color: Colors.blue,)),
                        ) : SizedBox(
                          height: 20,
                        ),
                        Center(
                          child: Padding(
                            padding: const EdgeInsets.only(
                             // top: 20,
                              left: 20,
                              right: 20,
                              bottom: 20,
                            ),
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
                        InkWell(
                          onLongPress: (){
                            if(role == "Admin" && snapshot.data?.docs[index]['Data']['Roles'] == "Teacher"){
                              showDialog<void>(
                                  context: context,
                                  barrierDismissible: false,
                                  // User must tap a button to close
                                  builder: (BuildContext context)
                              {
                                return AlertDialog(
                                  title: const Text('Are you sure, You want to delete it!'),
                                  content: SingleChildScrollView(
                                    child: Form(
                                      key: _formKey,
                                      child: TextFormField(
                                        controller: Confirm_Controller,
                                        keyboardType: TextInputType.name,
                                        decoration: const InputDecoration(
                                          hintText: 'Type yes/no',
                                        ),
                                        validator: (value) {
                                             if (value!.isEmpty) {
                                                 return "type yes/no";
                                              }
                                             return null;
                                             },
                                      ),
                                    ),
                                  ),
                                  actions: <Widget>[
                                    TextButton(
                                      child: const Text('Cancel'),
                                      onPressed: () {
                                        Navigator.of(
                                          context,
                                        ).pop(); // Dismiss the dialog
                                      },
                                    ),
                                    loading
                                        ? CircularProgressIndicator(
                                      color: Colors.purple,
                                    )
                                        : TextButton(
                                      child: const Text('Confirm'),
                                      onPressed: () {
                                        if(_formKey.currentState!.validate() && Confirm_Controller.text.toString().toLowerCase() == "yes")
                                          {
                                            setState(() {
                                              loading = true;
                                               Delete_Data(snapshot.data?.docs[index]['Data']);
                                            });
                                          }
                                        else if(_formKey.currentState!.validate() && Confirm_Controller.text.toString().toLowerCase() == "no"){
                                          Utils().toastMessage("Information can not be deleted!");
                                          Navigator.of(
                                            context,
                                          ).pop(); //
                                        }

                                      },
                                    ),
                                    //Navigator.push(context, MaterialPageRoute(builder: (BuildContext) => add_faculty_screen()));
                                  ],
                                );
                              });
                            }
                          },
                          child: Text(
                            snapshot.data?.docs[index]['Data']['Name'],
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 30,
                              fontFamily: 'font_1',
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Text(
                            snapshot
                                .data
                                ?.docs[index]['Data']['Qualification'],
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 20,
                              color: Colors.blue,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                        Padding(
                          padding: const EdgeInsets.only(
                            left: 12,
                            right: 12,
                            bottom: 25,
                          ),
                          child: Container(
                            height: 250,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: Colors.white,
                              border: BoxBorder.all(
                                color: Colors.black,
                                width: 2,
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: SingleChildScrollView(
                                child: Text(
                                  snapshot
                                      .data
                                      ?.docs[index]['Data']['About'],
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  void Delete_Data(Map Faculty_Data)async{
    var user_email = email().userEmail(Faculty_Data["Email"]);
    CollectionReference ref = FirebaseFirestore.instance.collection(
      "Email_Verification",
    );
    await ref
        .doc(user_email)
        .delete()
        .then((value) async {
      CollectionReference ref = FirebaseFirestore.instance.collection(
        "Faculty",
      );
      await ref.doc(user_email)
            .delete()
          .then((value) {
        Utils().toastMessage("Information can be deleted!");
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
