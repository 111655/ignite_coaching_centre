import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../../Utils.dart';
import 'Update_Profile_Screen.dart';


class ProfileScreen extends StatefulWidget {
  Map user_data;
  String Roles;
  ProfileScreen({super.key,required this.user_data,required this.Roles});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState(user_data,Roles);
}

class _ProfileScreenState extends State<ProfileScreen> {

  final _formKey = GlobalKey<FormState>();
  final Confirm_Controller = TextEditingController();
  bool loading = false;
  bool Delete_value = false;
  Map data ={};
  String Roles;
  _ProfileScreenState(this.data,this.Roles);

  @override
  Widget build(BuildContext context) {
    if(Delete_value){
      Navigator.pop(context);
    }
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
          primarySwatch: Colors.blue,
          appBarTheme: AppBarTheme(
              elevation: 0
          )
      ),
      home: Scaffold(
        appBar: AppBar(
          leading: BackButton(
            onPressed: (){
              Navigator.pop(context);
            },
          ),
          title: Text("Profile",style: TextStyle(fontSize: 25,color: Colors.black,fontWeight: FontWeight.bold),),
          centerTitle: true,
          actions: [
            Roles == "Admin" && data["Roles"] != "Past_Student" && data["Roles"] != "Others" ? PopupMenuButton(
            icon: Icon(Icons.more_vert),
              onSelected: (value)async{
              if(value == 1){
                Map Updated_User_Data;
                Updated_User_Data= await Navigator.push(context, MaterialPageRoute(builder: (context) => Update_Profile_Screen(User_Data: data,)));
                setState(() {
                  data = Updated_User_Data;
                });
              }
              else if(value == 2){

                  showDialog<void>(
                      context: context,
                      barrierDismissible: false,
                      // User must tap a button to close
                      builder: (BuildContext context)
                      {
                        return AlertDialog(
                          title: const Text('Are you sure, You want to remove it!'),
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
                                    Delete_Data(data);
                                  });
                                }
                                else if(_formKey.currentState!.validate() && Confirm_Controller.text.toString().toLowerCase() == "no"){
                                  Utils().toastMessage("Information can not be removed!");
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
              itemBuilder: (context) => [
                PopupMenuItem(child: Text("Update"),value: 1,),
                PopupMenuItem(child: Text("Remove"),value: 2,)
              ]

          ): Text("")
          ],
        ),
        body: Container(
          height: double.infinity,
          width: double.infinity,
          color: Colors.white,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.only(bottomLeft: Radius.circular(40),
                        bottomRight: Radius.circular(40)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius:50,
                        backgroundColor: Colors.white,
                        backgroundImage:
                        AssetImage('assets/student_profile.jpeg'),
                      ),
                      SizedBox(width: 10,),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 220,
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Text(
                                 data["Name"],
                                style: TextStyle(fontSize: 30,color: Colors.black,fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                          Text("Reg No. : ${data["reg_no"]}",
                            style: TextStyle(fontSize: 18,color: Colors.black,fontWeight: FontWeight.bold),)
                        ],
                      )
                    ],
                  ),
                ),
                SizedBox(height: 30,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    ProfileDetailRow(
                        title: 'Course', value: data["course"]),

                    ProfileDetailRow(title: 'Batch', value: data["batch"]),
                  ],
                ),

                SizedBox(height: 10,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    ProfileDetailRow(title: 'Date of Birth', value: data["DOB"]),
                    ProfileDetailRow(title: 'Gender', value: data["Gender"]),
                  ],
                ),
                // SizedBox(height: 10,),
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.spaceAround,
                //   children: [
                //     ProfileDetailRow(
                //         title: 'Academic Year', value:"2022"),
                //     ProfileDetailRow(title: 'Date of Birth', value: "18/02/2005"),
                //   ],
                // ),
                SizedBox(height: 20,),
                ProfileDetailColumn(
                  title: 'Email',
                  value: data["Email"],
                ),
                SizedBox(height: 10,),
                ProfileDetailColumn(
                  title: "Father's Name",
                  value: data["F_Name"],
                ),
                SizedBox(height: 10,),
                ProfileDetailColumn(
                  title: "Mother's Name",
                  value: data["M_Name"],
                ),
                SizedBox(height: 10,),
                ProfileDetailColumn(
                  title: 'Phone Number',
                  value: data["Phone_Number"],
                ),
                SizedBox(height: 20,),
                Text("Address :-",style: TextStyle(fontSize: 25,color: Colors.blue,fontWeight: FontWeight.bold),),
                SizedBox(height: 10,),
                ProfileDetailColumn(
                  title: 'Area',
                  value: data["Area"],
                ),
                SizedBox(height: 10,),
                ProfileDetailColumn(
                  title: 'District',
                  value:data["District"],
                ),
                SizedBox(height: 10,),
                ProfileDetailColumn(
                  title: 'Pincode',
                  value: data["Pincode"],
                ),
                SizedBox(height: 10,),
                ProfileDetailColumn(
                  title: 'Police Station',
                  value: data["Police_station"],
                ),
                SizedBox(height: 10,),
                ProfileDetailColumn(
                  title: 'State',
                  value:data["State"],
                )
              ],
            ),
          ),
        ),

      ),
    );
  }
  void Delete_Data(Map Student_Data)async{
    var user_email = email().userEmail(Student_Data["Email"]);

    Map StudentData = {
      'Roles': "Past_Student",
      'reg_no':  Student_Data["reg_no"],
      'course': Student_Data["course"],
      'batch':Student_Data["batch"],
      'Name': Student_Data["Name"],
      'Gender': Student_Data["Gender"],
      'DOB': Student_Data["DOB"],
      'Phone_Number': Student_Data["Phone_Number"],
      'Email': Student_Data["Email"],
      'F_Name': Student_Data["F_Name"],
      'M_Name': Student_Data["M_Name"],
      'Area': Student_Data["Area"],
      'District': Student_Data["District"],
      'Pincode': Student_Data["Pincode"],
      'Police_station': Student_Data["Police_station"],
      'State': Student_Data["State"],
      'Device_Token':Student_Data["Device_Token"],
      'Date':Student_Data["Date"],
      'img_url':Student_Data["img_url"],
    };

    Map Data = {
      'Roles': "Past_Student",
      'reg_no':  Student_Data["reg_no"],
      'course': Student_Data["course"],
      'batch':  Student_Data["batch"],
      'Email': Student_Data["Email"],
      'Name': Student_Data["Name"],
      'Device_Token':Student_Data["Device_Token"],
      'img_url':Student_Data["img_url"],
    };

    CollectionReference ref = FirebaseFirestore.instance.collection(
      "Email_Verification",
    );
    await ref
        .doc(user_email)
        .set({
      "Data" : Data
    }).then((value) async {
      CollectionReference ref = FirebaseFirestore.instance.collection("Past_Student");
      await ref.doc(user_email).set({
        'Data': StudentData
      }).then((value) async{
        CollectionReference ref = FirebaseFirestore.instance.collection(
          "Student_Data",
        );
        await ref.doc(user_email)
            .delete();
      }).then((value) {
        Utils().toastMessage("Information can be Remove!");
        Navigator.pop(context);
        setState(() {
          loading = false;
          Delete_value = true;
        });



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

class ProfileDetailRow extends StatelessWidget {
  const ProfileDetailRow({super.key, required this.title, required this.value});
  final String title;
  final String value;
  @override
  Widget build(BuildContext context) {
    return Container(
      // color: Colors.white,
      // width: 80,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(fontSize: 15,color: Colors.blue),
              ),

              Container(
                width: 145,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                      child: Text(value, style: TextStyle(fontSize: 20,color: Colors.black),))),

              SizedBox(
                width: 150,
                child: Divider(
                  thickness: 1.5,
                  color: Colors.grey,
                ),
              ),
            ],
          ),

        ],
      ),
    );
  }
}

class ProfileDetailColumn extends StatelessWidget {
  const ProfileDetailColumn(
      {super.key, required this.title, required this.value});
  final String title;
  final String value;
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(fontSize: 15,color: Colors.blue),
              ),
              SizedBox(height: 5,),
              Container(
                width: 300,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                      child: Text(value, style: TextStyle(fontSize: 20,color: Colors.black),))),

              SizedBox(
                width: 300,
                child: Divider(
                  thickness: 1.5,
                  color: Colors.grey,
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}

