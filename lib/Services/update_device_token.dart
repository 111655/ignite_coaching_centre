import 'dart:core';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'Notification_service.dart';

class updateDeviceToken{

  Future<void> updateDataIfNeeded(Map User_Data, String _userEmail) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    int? lastUpdateTimeMillis = prefs.getInt('last_data_update_timestamp');
    if (lastUpdateTimeMillis == null) {
      // First time, or no previous update recorded
      await prefs.setInt('last_data_update_timestamp', DateTime.now().millisecondsSinceEpoch);
      await _performDataUpdate(User_Data,_userEmail);
    } else {
      DateTime lastUpdateDateTime = DateTime.fromMillisecondsSinceEpoch(lastUpdateTimeMillis);
      DateTime now = DateTime.now();
      Duration difference = now.difference(lastUpdateDateTime);

      if (difference.inHours >= 24) {
        // More than 24 hours passed, perform update
        await prefs.setInt('last_data_update_timestamp', now.millisecondsSinceEpoch);
        await _performDataUpdate(User_Data,_userEmail);
      }
      else
        {
          print(difference);
        }
    }
  }

  Future<void> _performDataUpdate(Map User_Data, String _userEmail) async {
    {
      NotificationService notificationService = NotificationService();

      String DeviceToken = await notificationService.getDeviceToken();

      if(User_Data["Roles"] == "Students")
      {

        Map StudentData = {
          'Roles': User_Data["Roles"],
          'reg_no': User_Data["reg_no"],
          'course': User_Data["course"],
          'batch':User_Data["batch"],
          'Name': User_Data["Name"],
          'Gender': User_Data["Gender"],
          'DOB': User_Data["DOB"],
          'Phone_Number':User_Data["Phone_Number"],
          'Email': User_Data["Email"],
          'F_Name': User_Data["F_Name"],
          'M_Name': User_Data["M_Name"],
          'Area': User_Data["Area"],
          'District': User_Data["District"],
          'Pincode': User_Data["Pincode"],
          'Police_station': User_Data["Police_station"],
          'State': User_Data["State"],
          'Device_Token':DeviceToken.toString(),
          'img_url':User_Data["img_url"],
          'Date': User_Data['Date'],
        };
        Map Data = {
          'Roles': User_Data["Roles"],
          'reg_no': User_Data["reg_no"],
          'course': User_Data["course"],
          'batch':User_Data["batch"],
          'Name': User_Data["Name"],
          'Email': User_Data["Email"],
          'Name': User_Data["Name"],
          'Device_Token':DeviceToken.toString(),
          'Date': User_Data['Date'],
          'img_url':User_Data["img_url"],
        };
        CollectionReference ref = FirebaseFirestore.instance.collection("Email_Verification");
        await ref.doc(_userEmail).set({
          'Data': Data
        }).then((value)async {
          CollectionReference ref = FirebaseFirestore.instance.collection(
              "Student_Data");
          await ref.doc(_userEmail).set({
            'Data': StudentData
          });
        });
      }
      else if(User_Data["Roles"] == "Admin" ||  User_Data["Roles"] == "Teacher")
      {

        Map Faculty_Data = {
          'Roles': User_Data["Roles"],
          'Name': User_Data["Name"],
          'Email': User_Data["Email"],
          'Qualification': User_Data["Qualification"],
          'About':User_Data["About"],
          'Device_Token':DeviceToken.toString(),
          'img_url':User_Data["img_url"],
          'Date': User_Data['Date'],
        };
        Map Data = {
          'Roles': User_Data["Roles"],
          'Name':User_Data["Name"],
          'Email': User_Data["Email"],
          'Device_Token':DeviceToken.toString(),
          'img_url':User_Data["img_url"],
          'Date': User_Data['Date'],
        };

        CollectionReference ref = FirebaseFirestore.instance.collection(
          "Email_Verification",
        );
        await ref
            .doc(_userEmail)
            .set({'Data': Data})
            .then((value) async {
          CollectionReference ref = FirebaseFirestore.instance.collection(
              "Faculty");
          await ref.doc(_userEmail).set({'Data': Faculty_Data});
        });
      }
      else if(User_Data["Roles"] == "Past_Student")
      {
        {

          Map StudentData = {
            'Roles': User_Data["Roles"],
            'reg_no': User_Data["reg_no"],
            'course': User_Data["course"],
            'batch':User_Data["batch"],
            'Name': User_Data["Name"],
            'Gender': User_Data["Gender"],
            'DOB': User_Data["DOB"],
            'Phone_Number':User_Data["Phone_Number"],
            'Email': User_Data["Email"],
            'F_Name': User_Data["F_Name"],
            'M_Name': User_Data["M_Name"],
            'Area': User_Data["Area"],
            'District': User_Data["District"],
            'Pincode': User_Data["Pincode"],
            'Police_station': User_Data["Police_station"],
            'State': User_Data["State"],
            'Device_Token':DeviceToken.toString(),
            'img_url':User_Data["img_url"],
            'Date': User_Data['Date'],
          };
          Map Data = {
            'Roles': User_Data["Roles"],
            'reg_no': User_Data["reg_no"],
            'course': User_Data["course"],
            'batch':User_Data["batch"],
            'Name': User_Data["Name"],
            'Email': User_Data["Email"],
            'Name': User_Data["Name"],
            'Device_Token':DeviceToken.toString(),
            'img_url':User_Data["img_url"],
            'Date': User_Data['Date'],
          };
          CollectionReference ref = FirebaseFirestore.instance.collection("Email_Verification");
          await ref.doc(_userEmail).set({
            'Data': Data
          }).then((value)async {
            CollectionReference ref = FirebaseFirestore.instance.collection(
                "Past_Student");
            await ref.doc(_userEmail).set({
              'Data': StudentData
            });
          });
        }
      }
      else if(User_Data["Roles"] == "Others")
      {
        Map OthersData = {
          'Roles': User_Data["Roles"],
          'reg_no': User_Data["reg_no"],
          'course': User_Data["course"],
          'batch':User_Data["batch"],
          'Name': User_Data["Name"],
          'Gender': User_Data["Gender"],
          'DOB': User_Data["DOB"],
          'Phone_Number':User_Data["Phone_Number"],
          'Email': User_Data["Email"],
          'F_Name': User_Data["F_Name"],
          'M_Name': User_Data["M_Name"],
          'Area': User_Data["Area"],
          'District': User_Data["District"],
          'Pincode': User_Data["Pincode"],
          'Police_station': User_Data["Police_station"],
          'State': User_Data["State"],
          'Device_Token':DeviceToken.toString(),
          'img_url':User_Data["img_url"],
          'Date': User_Data['Date'],
        };
        Map Data = {
          'Roles': User_Data["Roles"],
          'reg_no': User_Data["reg_no"],
          'course': User_Data["course"],
          'batch':User_Data["batch"],
          'Name': User_Data["Name"],
          'Email': User_Data["Email"],
          'Name': User_Data["Name"],
          'Device_Token':DeviceToken.toString(),
          'img_url':User_Data["img_url"],
          'Date': User_Data['Date'],
        };
        CollectionReference ref = FirebaseFirestore.instance.collection("Email_Verification");
        await ref.doc(_userEmail).set({
          'Data': Data
        }).then((value)async {
          CollectionReference ref = FirebaseFirestore.instance.collection(
              "Others_Person");
          await ref.doc(_userEmail).set({
            'Data': OthersData
          });
        });
      }
    }
  }

}