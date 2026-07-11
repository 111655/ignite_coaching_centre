import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../HomeScreen.dart';
import '../Services/Notification_service.dart';
import '../Utils.dart';
import 'LoginPage.dart';


class OthersDetailForm extends StatefulWidget {
  var user_Email;

  OthersDetailForm({super.key,required this.user_Email});

  @override
  State<OthersDetailForm> createState() => _OthersDetailFormState(user_Email);
}

class _OthersDetailFormState extends State<OthersDetailForm> {
  NotificationService notificationService = NotificationService();
  bool loading = false;
  var user_Email;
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

  Color GenderErrorColor = Colors.blue;
  Color DOBErrorColor = Colors.blue;
  List gender=["Male","Female","Other"];

  String Gender = "";
  String DOB = "";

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

  _OthersDetailFormState(this.user_Email);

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
                  setState(() {
                    loading =true;
                  });

                  save_user_details();
                }
              },
              child: Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: loading ? CircularProgressIndicator(strokeWidth: 2, color : Colors.blue) :Text("Save",style: TextStyle(color: Colors.blue,fontSize: 20,fontWeight: FontWeight.bold),),
              ),
            )
          ],
          leading: BackButton(
            color: Colors.blue,
            onPressed: (){
              Navigator.push(
                  context, MaterialPageRoute(builder: (context) =>  LoginPage()));
            },
          ),
          title: Text("Your Profile",style: TextStyle(fontSize: 30,fontWeight:FontWeight.bold ,color: Colors.black),),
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
                          return 'Enter Your Name.';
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
                              return 'Enter Your Phone no.';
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
                      height: 90,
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
                        padding: const EdgeInsets.only(left: 30,top: 8,right: 30),
                        child: Column(
                           crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Email",
                              style: TextStyle(fontSize: 17,color: Colors.blue),
                            ),
                            SizedBox(height: 9,),
                            Text(user_Email, style: TextStyle(fontSize: 20,color: Colors.black),),

                            SizedBox(
                              width: 350,
                              child: Divider(
                                thickness: 1.5,
                                color: Colors.grey,
                              ),
                            )
                          ],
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
                              return "Enter Your Father's Name.";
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
                    Text("Address :-",style: TextStyle(fontSize: 30,color: Colors.blue,fontWeight: FontWeight.bold),),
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
                              return 'Enter Your Area.';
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
                              return 'Enter Your District.';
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
                              return 'Enter Your Pincode.';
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
                              return 'Enter Your Police Station.';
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
                              return 'Enter Your State.';
                            }
                            return null;
                          },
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
          ),
        ),

      ),
    );
  }

  void save_user_details()async{
    String DeviceToken = await notificationService.getDeviceToken();
    var user_email = email().userEmail(user_Email);
    String currentDateTime = DateTime.now().toString();
    Map Data = {
      'Roles': "Others",
      'reg_no': "....",
      'course': "....",
      'batch': "....",
      'Name': NameController.text.toString(),
      'Gender': Gender.toString(),
      'DOB': DOB.toString(),
      'Phone_Number': Phone_NoController.text.toString(),
      'Email': user_Email.toString(),
      'F_Name': F_NameController.text.toString(),
      'M_Name': M_NameController.text.toString(),
      'Area': AreaController.text.toString(),
      'District': DistrictController.text.toString(),
      'Pincode': PincodeController.text.toString(),
      'Police_station': PoliceStationController.text.toString(),
      'State': StateController.text.toString(),
      'Device_Token':DeviceToken.toString(),
      'Date': currentDateTime,
      'img_url':"",
    };

    Map Other_Data = {
      'Roles': "Others",
      'reg_no': "....",
      'course': "....",
      'batch': "....",
      'Name': NameController.text.toString(),
      'Email': user_Email.toString(),
      'Date': currentDateTime,
      'img_url':"",
    };
    CollectionReference ref = FirebaseFirestore.instance.collection("Email_Verification");
    await ref.doc(user_email).set({
      'Data': Other_Data,

    }).then((value)async{

      CollectionReference ref = FirebaseFirestore.instance.collection("Others_Person");
      await ref.doc(user_email).set({
        'Data': Data
      }).then((value){

        Utils().toastMessage("Submission Successfully");
        setState(() {
          loading = false;
        });
        Navigator.push(
            context, MaterialPageRoute(builder: (context) =>  Home(user_data: Data,)));
      });

    }).onError((error, stackTrace){
      Utils().toastMessage(error.toString());
      setState(() {
        loading = false;
      });
    });
  }

}


