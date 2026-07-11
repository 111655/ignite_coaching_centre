import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:ignite_android/screen/LoginPage.dart';
import 'package:ignite_android/screen/OthersDetailForm.dart';
import 'HomeScreen.dart';
import 'Services/update_device_token.dart';
import 'Utils.dart';

class SplashServices{

  void isLogin(BuildContext context)async{
    updateDeviceToken Update_Device_Token = updateDeviceToken();

    final auth = FirebaseAuth.instance;
    final user = auth.currentUser;

    if(user != null){
      var _Email = user?.email;
      var _userEmail = email().userEmail(_Email);
      final DocumentSnapshot userDoc = await FirebaseFirestore.instance
          .collection("Email_Verification")
          .doc(_userEmail)
          .get();
      if (!userDoc.exists) {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) =>
                    OthersDetailForm(user_Email: _userEmail)));
      } else {

        var UserData = userDoc.get('Data');
        var _Roles = UserData['Roles'];
        String Check_User_Roles = "";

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

        Update_Device_Token.updateDataIfNeeded(User_Data, _userEmail);
print(User_Data);
        Timer(const Duration(seconds: 3), (){
          Navigator.push(
              context, MaterialPageRoute(builder: (context) =>  Home(user_data: User_Data,)));
        });
      }
    }
    else{
      Timer(const Duration(seconds: 3), () => Navigator.push(context,
          MaterialPageRoute(builder: (context) => LoginPage())));
    }


  }

}