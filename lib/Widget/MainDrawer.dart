
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../HomeScreen.dart';
import '../screen/LoginPage.dart';
import 'DrawerListTile.dart';

class MainDrawer extends StatefulWidget {
  Map user_data;
  MainDrawer({super.key,required this.user_data});

  @override
  _MainDrawerState createState() => _MainDrawerState(user_data);
}

class _MainDrawerState extends State<MainDrawer> {
  var ID;
  Map data = {};
  Map Feedata = {};
  Map MarksData = {};
  var ExamType = "half_yearly_exam";
  final auth = FirebaseAuth.instance;

  _MainDrawerState(this.data);


  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        // DrawerListTile(
        //     imgpath: "home.png",
        //     name: "Home",
        //     ontap: () {
        //       Navigator.push(
        //         context,
        //         MaterialPageRoute(
        //           builder: (BuildContext context) => Home(ID: ID,),
        //         ),
        //       );
        //     }),

        /*DrawerListTile(
            imgpath: "classroom.png", name: "Class work", ontap: () {}),
        DrawerListTile(imgpath: "profile.png", name: "Profile", ontap: () {
          Navigator.push(
              context,
              MaterialPageRoute(
              builder: (BuildContext context) =>
              ProfileScreen(ID: ID,data: data,)));
        }),
        DrawerListTile(
          imgpath: "exam.png",
          name: "Examination",
          ontap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (BuildContext context) => PdfViewerPage(ID: ID,data: data,),
              ),
            );
          },
        ),
        DrawerListTile(
          imgpath: "Exam_Results.png",
          name: "Exam Results",
          ontap: () {
         if(MarksData["Hindi"] != null){
           Navigator.push(
             context,
             MaterialPageRoute(
               builder: (BuildContext context) => ExamResult(ID: ID,data: data,ExamData: MarksData,),
             ),
           );
         }
          },
        ),
        DrawerListTile(imgpath: "fee.png", name: "Fees", ontap: () {
           if(Feedata["name"] != null){
             Navigator.push(
               context,
               MaterialPageRoute(
                 builder: (BuildContext context) => FeeScreen(ID: ID,data: Feedata,UserData: data,),
               ),
             );
           }
        }),
        DrawerListTile(
            imgpath: "calendar.png", name: "Time Table", ontap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (BuildContext context) => Time_Table(ID: ID,data: data,),
            ),
          );
        }),
        DrawerListTile(imgpath: "library.png", name: "Library", ontap: () {}),
        DrawerListTile(
          imgpath: "downloads.png",
          name: "Downloads",
          ontap: () {},
        ),
        DrawerListTile(imgpath: "video.png", name: "Video ", ontap: () {}),
        DrawerListTile(
          imgpath: "leave_apply.png",
          name: "Leave apply",
          ontap: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (context) => LeaveApply(ID: ID,data: data,)));
            //  Navigator.push(
            //   context,
            //   MaterialPageRoute(
            //     builder: (BuildContext context) => LeaveApply(ID: ID,data: data,),
            //   ),
            // );
          },
        ),*/
        DrawerListTile(imgpath: "setting.gif", name: "Setting",
            ontap: () {

        }),
        DrawerListTile(
            imgpath: "about.png", name: "About", ontap: () {}),
        DrawerListTile(
            imgpath: "logout_4034229.png", name: "Logout",
            ontap: () {
              LogOut();
            }),
      ],
    );
  }

  void LogOut() {
    GoogleSignIn.instance.disconnect();
    auth.signOut().then((value) {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => LoginPage()));
    });
  }
}
