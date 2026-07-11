import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:ignite_android/screen/profile/profileScreen.dart';

import 'Add_Student_Data_Screen.dart';

class All_Student_Data extends StatefulWidget {
 Map User_Data;
  All_Student_Data({required this.User_Data,super.key});

  @override
  State<All_Student_Data> createState() => _All_Student_DataState(User_Data);
}

class _All_Student_DataState extends State<All_Student_Data> {
  bool loading = false;
  List data = [];
  final auth = FirebaseAuth.instance;
  final SemesterController = TextEditingController();
  var Roles ;
  final user = FirebaseAuth.instance.currentUser;
  @override
  void dispose() {
    super.dispose();
    SemesterController.dispose();
  }
  String AppBar_Title = "Student Data";
  var _firestore;
  var permission;
  Map User_Data;

  _All_Student_DataState(this.User_Data) {
         Roles = User_Data["Roles"];
         load_Data("Student_Data");
  }

  void load_Data( String Sector){
    var firestoreDB = FirebaseFirestore.instance
        .collection(Sector)
        .snapshots();
      _firestore = firestoreDB;
  }

  @override
  Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(
          title: Text(AppBar_Title),
          titleTextStyle: TextStyle(fontWeight: FontWeight.bold,color: Colors.black,fontSize: 25),
          centerTitle: true,
          backgroundColor: Colors.blue,
          automaticallyImplyLeading: true,
          actions: [
            Roles == "Admin" ? PopupMenuButton(
                icon: Icon(Icons.more_vert),
                onSelected: (value)async{
                      if(value == 1)
                        {
                          setState(() {
                            AppBar_Title = "Past Student Data";
                            load_Data("Past_Student");
                          });
                        }
                      else if(value == 2)
                        {
                          setState(() {
                            AppBar_Title = "Others Person";
                            load_Data("Others_Person");
                          });
                        }else if(value == 3)
                      {
                        setState(() {
                          AppBar_Title = "Student Data";
                          load_Data("Student_Data");
                        });
                      }


                },
                itemBuilder: (context) => [
                  PopupMenuItem(child: Text("Past Students"),value: 1,),
                  PopupMenuItem(child: Text("Other User"),value: 2,),
                  PopupMenuItem(child: Text("Students"),value: 3,)
                ]

            ): Text("")
          ],
        ),
        body: BodyContainer(context),
         floatingActionButton: Roles == "Admin" ? FloatingActionButton(
          onPressed: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => Add_Student_Data()));
          },
          child: Icon(Icons.add),
        ) : null,
      );
  }
  Widget BodyContainer(BuildContext context2){
    return Container(
        decoration: BoxDecoration(color: Colors.white),
        child: StreamBuilder(
            stream: _firestore,
            builder: (BuildContext context,
                AsyncSnapshot<QuerySnapshot> snapshot) {
              if (!snapshot.hasData)
                return Center(
                    child: Container(
                        height: 100,
                        width: 100,
                        child: CircularProgressIndicator()));
              return ListView.builder(
                  itemCount: snapshot.data?.docs.length,
                  itemBuilder: (context, int index) {
                    return Padding(
                      padding:
                      const EdgeInsets.only(top: 15, left: 15, right: 15),
                      child: InkWell(
                        onTap: (){
                          Navigator.push(context2, MaterialPageRoute(builder: (context)
                          => ProfileScreen(user_data:snapshot.data?.docs[index]['Data'],Roles: Roles,)));
                        },
                        child: Container(
                            height: 160,
                            width: MediaQuery.of(context).size.width * 1,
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
                            child: SingleChildScrollView(
                              scrollDirection: Axis.vertical,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  Container(
                                    height: 110,
                                    child: Row(
                                      children: [
                                        SizedBox(
                                          width: 12,
                                        ),
                                        Container(
                                          height: 100,
                                          width: MediaQuery.of(context).size.width * .230,
                                          decoration: BoxDecoration(
                                              borderRadius:
                                              BorderRadius.circular(10),
                                              border: Border.all(
                                                color: Colors.blue,
                                              )),
                                          child: snapshot.data?.docs[index]['Data']
                                          ['Profile_URL'] != null ? Padding(
                                            padding: const EdgeInsets.all(5),
                                            child: Image.network(snapshot.data?.docs[index]['Data']
                                            ['Profile_URL'], fit: BoxFit.cover),
                                          ) :
                                          Icon(
                                            Icons.perm_identity,
                                            size: 80,
                                            color: Colors.lightBlueAccent,
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              top: 5, left: 10),
                                          child: Column(
                                            crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                mainAxisAlignment:
                                                MainAxisAlignment.start,
                                                children: [
                                                  Text("Reg no. :  ",
                                                      style: TextStyle(
                                                          fontSize: 15,
                                                          color: Colors.blue,fontWeight: FontWeight.bold)),
                                                  Text(
                                                      snapshot.data?.docs[index]['Data']
                                                      ['reg_no'],
                                                      style: TextStyle(
                                                          fontSize: 16,
                                                          color: Colors.black)),
                                                  // SizedBox(width: MediaQuery.of(context).size.width * .160,),
                                                  // CircleAvatar(
                                                  //   backgroundColor: Colors.blue,
                                                  //   child: Text((index + 1).toString(),style: TextStyle(
                                                  //       fontSize: 20,
                                                  //       color: Colors.black)),
                                                  // )
                                                ],
                                              ),
                                              SizedBox(
                                                height: 3,
                                              ),
                                              Row(
                                                mainAxisAlignment:
                                                MainAxisAlignment.start,
                                                children: [
                                                  Text("DOB  :  ",
                                                      style: TextStyle(
                                                          fontSize: 15,
                                                          color: Colors.blue,fontWeight: FontWeight.bold)),
                                                  Text(
                                                      snapshot.data?.docs[index]['Data']
                                                      ['DOB'],
                                                      style: TextStyle(
                                                          fontSize: 16,
                                                          color: Colors.black)),
                                                ],
                                              ),
                                              SizedBox(
                                                height: 3,
                                              ),
                                              Row(
                                                mainAxisAlignment:
                                                MainAxisAlignment.start,
                                                children: [
                                                  Text("S-",
                                                      style: TextStyle(
                                                          fontSize: 15,
                                                          color: Colors.blue,fontWeight: FontWeight.bold)),
                                                  Icon(
                                                    Icons.phone,
                                                    color: Colors.blue,
                                                    size: 15,
                                                  ),
                                                  Text(" :  ",
                                                      style: TextStyle(
                                                          fontSize: 15,
                                                          color: Colors.blue)),
                                                  Text(
                                                      snapshot.data?.docs[index]['Data']
                                                      ['Phone_Number'],
                                                      style: TextStyle(
                                                          fontSize: 16,
                                                          color: Colors.black)),
                                                ],
                                              ),
                                              SizedBox(
                                                height: 3,
                                              ),
                                              Row(
                                                mainAxisAlignment:
                                                MainAxisAlignment.start,
                                                children: [
                                                  Text("Gender : ",
                                                      style: TextStyle(
                                                          fontSize: 15,
                                                          color: Colors.blue,fontWeight: FontWeight.bold)),
                                                  Text(
                                                      snapshot.data?.docs[index]['Data']
                                                      ['Gender'],
                                                      style: TextStyle(
                                                          fontSize: 16,
                                                          color: Colors.black)),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Text("  Name :  ",
                                          style: TextStyle(
                                              fontSize: 15,
                                              color: Colors.blue,fontWeight: FontWeight.bold)),
                                      Container(
                                        width: 250,
                                        child: SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          child: Text(
                                              snapshot.data?.docs[index]['Data']['Name'],
                                              style: TextStyle(
                                                  fontSize: 16,
                                                  color: Colors.black)),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Text("  Email :  ",
                                          style: TextStyle(
                                              fontSize: 15,
                                              color: Colors.blue,fontWeight: FontWeight.bold)),
                                      Container(
                                        width: 250,
                                        child: SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          child: Text(
                                              snapshot.data?.docs[index]['Data']['Email'],
                                              style: TextStyle(
                                                  fontSize: 16,
                                                  color: Colors.black)),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            )),
                      ),
                    );
                  });
            }));
  }
}
