import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../../Utils.dart';
import '../All_Atudent_Show_Screen.dart';


class Update_Profile_Screen extends StatefulWidget {
Map User_Data;
  Update_Profile_Screen({super.key,required this.User_Data});

  @override
  State<Update_Profile_Screen> createState() => _Update_Profile_ScreenState(User_Data);
}

class _Update_Profile_ScreenState extends State<Update_Profile_Screen> {
  bool loading = false;
  final _formKey = GlobalKey<FormState>();
  String NameController = "";
  String Phone_NoController = "";
  String F_NameController = "";
  String M_NameController = "";
  String AreaController = "";
  String DistrictController = "";
  String PincodeController = "";
  String PoliceStationController = "";
  String StateController = "";
  String RegNoController = "";
  String Email_Controller = "";
  String BatchController = "";
  String CourseController = "";


  List gender=["Male","Female","Other"];
  Map User_Data;
  String Gender = "";
  String DOB = "";

  Color GenderErrorColor = Colors.blue;
  Color DOBErrorColor = Colors.blue;

  _Update_Profile_ScreenState(this.User_Data) {
    NameController = User_Data["Name"];
    Phone_NoController = User_Data["Phone_Number"];
    F_NameController = User_Data["F_Name"];
    M_NameController = User_Data["M_Name"];
    AreaController = User_Data["Area"];
    DistrictController = User_Data["District"];
    PincodeController = User_Data["Pincode"];
    PoliceStationController = User_Data["Police_station"];
    StateController = User_Data["State"];
    RegNoController = User_Data["reg_no"];
    Email_Controller = User_Data["Email"];
    BatchController = User_Data["batch"];
    CourseController = User_Data["course"];
    Gender = User_Data["Gender"];
    DOB = User_Data["DOB"];
  }

  Row addRadioButton(int btnValue, String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: <Widget>[
        Radio(
          activeColor: Colors.blue,
          value: gender[btnValue],
          groupValue: Gender,
          onChanged: (value){
            setState(() {
              Gender=value;
            });
          },
        ),
        Text(title,style: TextStyle(color: Colors.blue),)
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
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
          backgroundColor: Colors.blue.shade300,
          actions: [
            InkWell(
              onTap: ()async{
                  setState(() {
                    loading =true;
                  });
                  update_user_details();

              },
              child: Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: loading ? CircularProgressIndicator(strokeWidth: 2, color : Colors.black)
                    :Text("Update",style: TextStyle(color: Colors.black,fontSize: 17,fontWeight: FontWeight.bold),),
              ),
            )
          ],
          leading: BackButton(
            color: Colors.black,
            onPressed: (){
              Navigator.pop(context);
            },
          ),
          title: Text("Profile",style: TextStyle(fontSize: 30,fontWeight:FontWeight.bold ,color: Colors.black),),
          centerTitle: true,
        ),
        body: Container(
          height: double.infinity,
          width: double.infinity,
          color: Colors.white,
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Padding(
                padding: const EdgeInsets.only(top: 10,left: 15,right: 15),
                child: Column(
                  children: [
                    Container(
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
                    SizedBox(
                      height: 10,
                    ),
                    Container(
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
                          initialValue: User_Data["reg_no"],
                          onChanged: (value) {
                            RegNoController = value;
                          },
                          maxLines: 1,
                          keyboardType: TextInputType.number,
                          style: TextStyle(
                              fontSize: 22, color: Colors.black),
                          decoration: InputDecoration(
                            label: Text(
                              "Reg no. ",
                              style: TextStyle(
                                  color: Colors.blue, fontSize: 18),
                            ),
                            //border: InputBorder.none,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Container(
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
                          initialValue: User_Data["Name"],
                          onChanged: (value) {
                            NameController = value;
                          },
                          maxLines: 1,
                          keyboardType: TextInputType.name,
                          style: TextStyle(
                              fontSize: 22, color: Colors.black),
                          decoration: InputDecoration(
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
                    SizedBox(
                      height: 10,
                    ),
                    Container(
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
                          initialValue: User_Data["course"],
                          onChanged: (value) {
                            CourseController = value;
                          },
                          maxLines: 1,
                          keyboardType: TextInputType.name,
                          style: TextStyle(
                              fontSize: 22, color: Colors.black),
                          decoration: InputDecoration(
                            label: Text(
                              "Course",
                              style: TextStyle(
                                  color: Colors.blue, fontSize: 18),
                            ),
                            //border: InputBorder.none,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Container(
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
                          initialValue: User_Data["batch"],
                          onChanged: (value) {
                            BatchController = value;
                          },
                          maxLines: 1,
                          keyboardType: TextInputType.visiblePassword,
                          style: TextStyle(
                              fontSize: 22, color: Colors.black),
                          decoration: InputDecoration(
                            label: Text(
                              "Batch",
                              style: TextStyle(
                                  color: Colors.blue, fontSize: 18),
                            ),
                            //border: InputBorder.none,
                          ),
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Enter Batch Timing';
                            }
                            return null;
                          },
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Container(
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
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Gender",style: TextStyle(color: GenderErrorColor,fontSize: 18),),
                            Row(
                              children: <Widget>[
                                addRadioButton(0, 'Male'),
                                addRadioButton(1, 'Female'),
                                addRadioButton(2, 'Others'),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Container(
                      height: 100,
                      width: double.infinity,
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
                      child: InkWell(
                        onTap: () async {
                          DateTime? datePicked = await showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime(1960),
                              lastDate: DateTime.now());
                          if (datePicked != null) {
                            setState(() {
                              DOB =
                              "${datePicked.day}-${datePicked.month}-${datePicked.year}";
                            });
                          }
                        },
                        child:Padding(
                          padding: const EdgeInsets.only(top: 10,left: 30,right: 30),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Date of Birth",style: TextStyle(color: DOBErrorColor,fontSize: 18)),
                              SizedBox(
                                height: 5,
                              ),
                              Text(
                                DOB,
                                style: TextStyle(
                                    color: Colors.black, fontSize: 20),
                              ),
                              Divider(
                                height: 3,
                                color: Colors.black,
                                thickness: 1,
                              )
                              // Icon(Icons.arrow_drop_down_circle_outlined,color: Colors.deepOrange,),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Container(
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
                        padding: const EdgeInsets.only(top: 10,left: 30,right: 30,bottom: 20),
                        child: TextFormField(
                          initialValue: User_Data["Phone_Number"],
                          onChanged: (value) {
                            Phone_NoController = value;
                          },
                          keyboardType: TextInputType.name,
                          style: TextStyle(
                              fontSize: 22, color: Colors.black),
                          decoration: InputDecoration(
                            label: Text(
                              "Phone No.",
                              style: TextStyle(
                                  color: Colors.blue, fontSize: 18),
                            ),
                            //border: InputBorder.none,
                          ),

                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Container(
                      width: double.infinity,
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
                        padding: const EdgeInsets.only(top: 10,left: 30,right: 30,bottom: 20),
                        child:Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Email",style: TextStyle(color: Colors.blue,fontSize: 16),),
                            Text(User_Data["Email"],style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.bold))
                          ],
                        )
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Container(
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
                          initialValue: User_Data["F_Name"],
                          onChanged: (value) {
                            F_NameController = value;
                          },
                          maxLines: 1,
                          keyboardType: TextInputType.name,
                          style: TextStyle(
                              fontSize: 22, color: Colors.black),
                          decoration: InputDecoration(
                            label: Text(
                              "Father's Name",
                              style: TextStyle(
                                  color: Colors.blue, fontSize: 18),
                            ),
                            //border: InputBorder.none,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Container(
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
                        padding: const EdgeInsets.only(top: 10,left: 30,right: 30,bottom: 20),
                        child: TextFormField(
                          initialValue: User_Data["M_Name"],
                          onChanged: (value) {
                            M_NameController = value;
                          },
                          maxLines: 1,
                          keyboardType: TextInputType.name,
                          style: TextStyle(
                              fontSize: 22, color: Colors.black),
                          decoration: InputDecoration(
                            label: Text(
                              "Mother's Name",
                              style: TextStyle(
                                  color: Colors.blue, fontSize: 18),
                            ),
                            //border: InputBorder.none,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),

                    Text("Address :-",style: TextStyle(fontSize: 25,color: Colors.blue,fontWeight: FontWeight.bold),),
                    SizedBox(
                      height: 20,
                    ),
                    Container(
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
                          initialValue: User_Data["Area"],
                          onChanged: (value) {
                            AreaController = value;
                          },
                          maxLines: 1,
                          keyboardType: TextInputType.name,
                          style: TextStyle(
                              fontSize: 22, color: Colors.black),
                          decoration: InputDecoration(
                            label: Text(
                              "Area",
                              style: TextStyle(
                                  color: Colors.blue, fontSize: 18),
                            ),
                            //border: InputBorder.none,
                          ),

                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Container(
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
                          initialValue: User_Data["District"],
                          onChanged: (value) {
                            DistrictController = value;
                          },
                          maxLines: 1,
                          keyboardType: TextInputType.name,
                          style: TextStyle(
                              fontSize: 22, color: Colors.black),
                          decoration: InputDecoration(
                            label: Text(
                              "District",
                              style: TextStyle(
                                  color: Colors.blue, fontSize: 18),
                            ),
                            //border: InputBorder.none,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Container(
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
                          initialValue: User_Data["Pincode"],
                          onChanged: (value) {
                            PincodeController = value;
                          },
                          maxLines: 1,
                          keyboardType: TextInputType.number,
                          style: TextStyle(
                              fontSize: 22, color: Colors.black),
                          decoration: InputDecoration(
                            label: Text(
                              "Pincode",
                              style: TextStyle(
                                  color: Colors.blue, fontSize: 18),
                            ),
                            //border: InputBorder.none,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Container(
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
                          initialValue: User_Data["Police_station"],
                          onChanged: (value) {
                            PoliceStationController = value;
                          },
                          maxLines: 1,
                          keyboardType: TextInputType.name,
                          style: TextStyle(
                              fontSize: 22, color: Colors.black),
                          decoration: InputDecoration(
                            label: Text(
                              "Police Station",
                              style: TextStyle(
                                  color: Colors.blue, fontSize: 18),
                            ),
                            //border: InputBorder.none,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Container(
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
                          initialValue: User_Data["State"],
                          onChanged: (value) {
                            StateController= value;
                          },
                          maxLines: 1,
                          keyboardType: TextInputType.name,
                          style: TextStyle(
                              fontSize: 22, color: Colors.black),
                          decoration: InputDecoration(
                            label: Text(
                              "State",
                              style: TextStyle(
                                  color: Colors.blue, fontSize: 18),
                            ),
                            //border: InputBorder.none,
                          ),
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Enter State.';
                            }
                            return null;
                          },
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 30,
                    ),

                  ],
                ),
              ),
            ),
          ),
        ),

      ),
    );
  }

  void update_user_details()async{
    var User_Email = Email_Controller.toString();
    var user_email = email().userEmail(User_Email);
    Map StudentData = {
      'Roles': "Students",
      'reg_no':  RegNoController.toString(),
      'course': CourseController.toString(),
      'batch':BatchController.toString(),
      'Name': NameController.toString(),
      'Gender': Gender.toString(),
      'DOB': DOB.toString(),
      'Phone_Number': Phone_NoController.toString(),
      'Email': Email_Controller.toString(),
      'F_Name': F_NameController.toString(),
      'M_Name': M_NameController.toString(),
      'Area': AreaController.toString(),
      'District': DistrictController.toString(),
      'Pincode': PincodeController.toString(),
      'Police_station': PoliceStationController.toString(),
      'State': StateController.toString(),
      'Device_Token':User_Data["Device_Token"],
      'img_url':User_Data["img_url"],
      'Date':User_Data["Date"],
    };
    Map Data = {
      'Roles': "Students",
      'reg_no':  RegNoController.toString(),
      'course': CourseController.toString(),
      'batch':BatchController.toString(),
      'Email': Email_Controller.toString(),
      'Name': NameController.toString(),
      'img_url':User_Data["img_url"],
      'Date':User_Data["Date"],
    };
    CollectionReference ref = FirebaseFirestore.instance.collection("Email_Verification");
    await ref.doc(user_email).set({
      'Data': Data,
    }).then((value)async{
      CollectionReference ref = FirebaseFirestore.instance.collection("Student_Data");
      await ref.doc(user_email).set({
        'Data': StudentData
      }).then((value) {
        Utils().toastMessage("Update Successfully");
        setState(() {
          loading = false;
        });

        Navigator.pop(context,StudentData);

      });
    }).onError((error, stackTrace){
      Utils().toastMessage(error.toString());
      setState(() {
        loading = false;
      });
    });
  }

}


