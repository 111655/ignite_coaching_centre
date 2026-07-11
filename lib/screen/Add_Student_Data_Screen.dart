import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../Utils.dart';

class Add_Student_Data extends StatefulWidget {

  Add_Student_Data({super.key,});

  @override
  State<Add_Student_Data> createState() => _Add_Student_DataState();
}

class _Add_Student_DataState extends State<Add_Student_Data> {
  bool loading = false;
  final _formKey = GlobalKey<FormState>();
  final NameController = TextEditingController();
  final Phone_NoController = TextEditingController();
  final F_NameController = TextEditingController();
  final M_NameController = TextEditingController();
  final AreaController = TextEditingController();
  final DistrictController = TextEditingController();
  final PincodeController = TextEditingController();
  final PoliceStationController = TextEditingController();
  final StateController = TextEditingController();
  final RegNoController = TextEditingController();
  final Email_Controller = TextEditingController();
  final BatchController = TextEditingController();
  final CourseController = TextEditingController();


  List gender=["Male","Female","Other"];

  String Gender = "";
  String DOB = "";

 Color GenderErrorColor = Colors.blue;
 Color DOBErrorColor = Colors.blue;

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
                if(Gender == "" ){
                  setState(() {
                    GenderErrorColor = Colors.red;
                  });
                }
                else{
                  setState(() {
                    GenderErrorColor = Colors.blue;
                  });
                }
                if(DOB == "" ){
                  setState(() {
                    DOBErrorColor = Colors.red;
                  });
                }
                else{
                  setState(() {
                    DOBErrorColor = Colors.blue;
                  });
                }
                if(_formKey.currentState!.validate()  &&  Gender != ""){

                  int value = await check_user_email();
                  if(value == 0)
                    {
                      setState(() {
                        loading =true;
                      });
                      save_user_details();
                    }
                  else{
                    showDialog<void>(
                        context: context,
                        barrierDismissible: false,
                        builder: (BuildContext context)
                        {
                          return AlertDialog(
                            title: const Text('This Email Already Used By Other User!\nPlease Use Other Email'),
                            actions: <Widget>[
                              TextButton(
                                child: const Text('Cancel'),
                                onPressed: () {
                                  Navigator.of(
                                    context,
                                  ).pop(); // Dismiss the dialog
                                },
                              ),
                            ],
                          );
                        });
                  }

                }
              },
              child: Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: loading ? CircularProgressIndicator(strokeWidth: 2, color : Colors.black)
                    :Text("Save",style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.bold),),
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
                          controller: RegNoController,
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
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Enter Reg no.';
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
                        child: TextFormField(
                          controller: NameController,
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
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Enter Student Name';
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
                        child: TextFormField(
                          controller: CourseController,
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
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Enter Course Name';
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
                        child: TextFormField(
                          controller: BatchController,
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
                          controller: Phone_NoController,
                          maxLines: 1,
                          keyboardType: TextInputType.number,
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
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Enter Student Phone no.';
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
                        padding: const EdgeInsets.only(top: 10,left: 30,right: 30,bottom: 20),
                        child: TextFormField(
                          controller: Email_Controller,
                          maxLines: 1,
                          keyboardType: TextInputType.emailAddress,
                          style: TextStyle(
                              fontSize: 22, color: Colors.black),
                          decoration: InputDecoration(
                            label: Text(
                              "Email",
                              style: TextStyle(
                                  color: Colors.blue, fontSize: 18),
                            ),
                            //border: InputBorder.none,
                          ),
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Enter Student Email';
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
                        child: TextFormField(
                          controller: F_NameController,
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
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "Enter Student Father's Name.";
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
                        padding: const EdgeInsets.only(top: 10,left: 30,right: 30,bottom: 20),
                        child: TextFormField(
                          controller: M_NameController,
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
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "Enter Your Mother's Name.";
                            }
                            return null;
                          },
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
                          controller: AreaController,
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
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Enter Area.';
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
                        child: TextFormField(
                          controller: DistrictController,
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
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Enter District.';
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
                        child: TextFormField(
                          controller: PincodeController,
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
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Enter Pincode.';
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
                        child: TextFormField(
                          controller: PoliceStationController,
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
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Enter Police Station.';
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
                        child: TextFormField(
                          controller: StateController,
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

  void save_user_details()async{
    var User_Email = Email_Controller.text.toString();
    var user_email = email().userEmail(User_Email);
    String currentDateTime = DateTime.now().toString();
    Map StudentData = {
      'Roles': "Students",
      'reg_no':  RegNoController.text.toString(),
      'course': CourseController.text.toString(),
      'batch':BatchController.text.toString(),
      'Name': NameController.text.toString(),
      'Gender': Gender.toString(),
      'DOB': DOB.toString(),
      'Phone_Number': Phone_NoController.text.toString(),
      'Email': Email_Controller.text.toString(),
      'F_Name': F_NameController.text.toString(),
      'M_Name': M_NameController.text.toString(),
      'Area': AreaController.text.toString(),
      'District': DistrictController.text.toString(),
      'Pincode': PincodeController.text.toString(),
      'Police_station': PoliceStationController.text.toString(),
      'State': StateController.text.toString(),
      'Date': currentDateTime,
      'Device_Token':"",
      'img_url':"",
    };
    Map Data = {
      'Roles': "Students",
      'reg_no':  RegNoController.text.toString(),
      'course': CourseController.text.toString(),
      'batch':BatchController.text.toString(),
      'Email': Email_Controller.text.toString(),
      'Name': NameController.text.toString(),
      'Date': currentDateTime,
      'img_url':"",
    };
    CollectionReference ref = FirebaseFirestore.instance.collection("Email_Verification");
    await ref.doc(user_email).set({
      'Data': Data,

    }).then((value)async{
      CollectionReference ref = FirebaseFirestore.instance.collection("Student_Data");
      await ref.doc(user_email).set({
        'Data': StudentData
      }).then((value) {
        Utils().toastMessage("Submission Successfully");
        setState(() {
          loading = false;
        });
        Navigator.pop(context);
        // Navigator.push(
        //     context, MaterialPageRoute(builder: (context) =>  All_Student_Data()));

      });
      }).onError((error, stackTrace){
      Utils().toastMessage(error.toString());
      setState(() {
        loading = false;
      });
    });
  }

  Future<int> check_user_email()async{
    var _userEmail = email().userEmail(Email_Controller.text.toString());
    final DocumentSnapshot userDoc = await FirebaseFirestore.instance
        .collection("Email_Verification")
        .doc(_userEmail)
        .get();
    if (!userDoc.exists) {
      return 0;
    }
    else{
      var UserData = userDoc.get('Data');
      var _Roles = UserData['Roles'];
      String Check_User_Roles = "";

      if(_Roles == "Admin"  || _Roles == "Teacher" || _Roles == "Students")
      {
        return 1;
      }
      else if(_Roles == "Others")
      {
        Check_User_Roles = "Others_Person";
      }
      else if(_Roles == "Past_Student")
      {
        Check_User_Roles = "Past_Student";
      }

      CollectionReference ref = FirebaseFirestore.instance.collection(Check_User_Roles);
      await ref.doc(_userEmail)
          .delete();
    }
     return 0;
  }

}


