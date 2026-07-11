import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ignite_android/Services/Notification_service.dart';
import 'package:ignite_android/screen/All_Atudent_Show_Screen.dart';
import 'package:ignite_android/screen/FacultyScreen.dart';
import 'package:ignite_android/screen/profile/profileScreen.dart';
import 'package:ignite_android/screen/query_screen.dart';

import 'Widget/AppBar.dart';
import 'Widget/BouncingButton.dart';
import 'Widget/DashBoardCard.dart';
import 'Widget/MainDrawer.dart';
import 'Widget/UserDetailCard.dart';



class Home extends StatefulWidget {
  Map user_data;
  Home({super.key,required this.user_data});

  @override
  // ignore: library_private_types_in_public_api
  _HomeState createState() => _HomeState(user_data);
}

class _HomeState extends State<Home> with SingleTickerProviderStateMixin {

  NotificationService notificationService = NotificationService();

  late Animation animation, delayedAnimation, muchDelayedAnimation, leftCurve;
  late AnimationController animationController;
  Map USER_DATA;
  Map User_Data={};
  List UserAttend=[];

  _HomeState(this.USER_DATA){
    User_Data = USER_DATA;
  }

  @override
  void initState(){
    super.initState();
    notificationService.requestNotificationPermission();
    // FcmService.firebaseInit();
    notificationService.firebaseInit(context);
    notificationService.setupInteractMessage(context);

    animationController =
        AnimationController(duration: const Duration(seconds: 3), vsync: this);
    animation = Tween(begin: -1.0, end: 0.0).animate(CurvedAnimation(
        parent: animationController, curve: Curves.fastOutSlowIn));

    delayedAnimation = Tween(begin: -1.0, end: 0.0).animate(CurvedAnimation(
        parent: animationController,
        curve: const Interval(0.5, 1.0, curve: Curves.fastOutSlowIn)));

    muchDelayedAnimation = Tween(begin: -1.0, end: 0.0).animate(CurvedAnimation(
        parent: animationController,
        curve: const Interval(0.8, 1.0, curve: Curves.fastOutSlowIn)));

    leftCurve = Tween(begin: -1.0, end: 0.0).animate(CurvedAnimation(
        parent: animationController,
        curve: const Interval(0.5, 1.0, curve: Curves.easeInOut)));

  }
  @override
  void dispose() {
    // TODO: implement dispose
    animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    // final double height = MediaQuery.of(context).size.height;

    animationController.forward();
    return AnimatedBuilder(
      animation: animationController,
      builder: (BuildContext context, Widget? child) {
        final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
        return WillPopScope(
          onWillPop: () async {
            SystemNavigator.pop();
            return true;
          },
          child: Scaffold(
            key: scaffoldKey,
            drawer:  Drawer(
              elevation: 0,
              child: MainDrawer(user_data: User_Data,),
            ),
            appBar: CommonAppBar(
              menuenabled: true,
              ontap: () {
                scaffoldKey.currentState!.openDrawer();
              },
              title: "Dashboard",
              userEmail: User_Data['Email'],
              UserDate: User_Data['Date'],
            ),
            body: ListView(
              children: [
                UserDetailCard(user_data: User_Data,),
                Padding(
                  padding: const EdgeInsets.fromLTRB(30.0, 10, 30, 10),
                  child: Container(
                    alignment: const Alignment(1.0, 0),
                    child: Padding(
                      padding: const EdgeInsets.only(top: 10.0, right: 20.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Transform(
                            transform: Matrix4.translationValues(
                                muchDelayedAnimation.value * width, 0, 0),
                            child: Bouncing(
                              onPress: () {
                                /*Navigator.push(
                                         context,
                                            MaterialPageRoute(
                                               builder: (BuildContext context) =>
                                            Attendance(ID: ID, data: data, userAttend: UserAttend,),
                                           ));*/

                              },
                              child: const DashboardCard(
                                name: "Media",
                                imgpath: "Media.png",
                              ),
                            ),
                          ),
                          Transform(
                            transform: Matrix4.translationValues(
                                delayedAnimation.value * width, 0, 0),
                            child: Bouncing(
                              onPress: (){
                                  if(User_Data["Roles"] == "Admin" || User_Data["Roles"] == "Teacher"){
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (BuildContext context) =>
                                                All_Student_Data(User_Data: User_Data,)
                                        ));
                                  }
                                  else{
                                    Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (BuildContext context) =>
                                                  ProfileScreen(user_data: User_Data,Roles: User_Data["Roles"],),
                                            ));
                                  }

                              },
                              child: const DashboardCard(
                                name: "Profile",
                                imgpath: "profile.png",
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(30.0, 10, 30, 10),
                  child: Container(
                    alignment: const Alignment(1.0, 0),
                    child: Padding(
                      padding: const EdgeInsets.only(top: 10.0, right: 20.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Transform(
                            transform: Matrix4.translationValues(
                                muchDelayedAnimation.value * width, 0, 0),
                            child: Bouncing(
                              onPress: () {
                                /*Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (BuildContext context) =>
                                      PdfViewerPage(ID: ID,data: data,)
                                       // ExamResult(ID: ID,data: data,),
                                    ));*/
                              },
                              child: const DashboardCard(
                                name: "Course",
                                imgpath: "course.png",
                              ),
                            ),
                          ),
                          Transform(
                            transform: Matrix4.translationValues(
                                delayedAnimation.value * width, 0, 0),
                            child: Bouncing(
                              onPress: () {
                                /*Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (BuildContext context) =>
                                            Time_Table(ID: ID,data: data,)
                                      // ExamResult(ID: ID,data: data,),
                                    ));*/
                              },
                              child: const DashboardCard(
                                name: "Schedule",
                                imgpath: "schedule.png",
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(30.0, 10, 30, 10),
                  child: Container(
                    alignment: const Alignment(1.0, 0),
                    child: Padding(
                      padding: const EdgeInsets.only(top: 10.0, right: 20.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Transform(
                            transform: Matrix4.translationValues(
                                muchDelayedAnimation.value * width, 0, 0),
                            child: Bouncing(
                              onPress: () {},
                              child: const DashboardCard(
                                name: "Notes",
                                imgpath: "library.png",
                              ),
                            ),
                          ),
                          Transform(
                            transform: Matrix4.translationValues(
                                delayedAnimation.value * width, 0, 0),
                            child: Bouncing(
                              onPress: () {
                                /*Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (BuildContext context) =>
                                             VideoPlayer()

                                    ));*/
                              },
                              child: const DashboardCard(
                                name: "Certificate",
                                imgpath: "certificate.png",
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(30.0, 10, 30, 10),
                  child: Container(
                    alignment: const Alignment(1.0, 0),
                    child: Padding(
                      padding: const EdgeInsets.only(top: 10.0, right: 20.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Transform(
                            transform: Matrix4.translationValues(
                                muchDelayedAnimation.value * width, 0, 0),
                            child: Bouncing(
                              onPress: () {
                                  Navigator.push(context, MaterialPageRoute(builder: (BuildContext) => faculty_screen(User_Data: User_Data,)));
                              },
                              child: const DashboardCard(
                                name: "Faculty",
                                imgpath: "faculty.png",
                              ),
                            ),
                          ),
                          Transform(
                            transform: Matrix4.translationValues(
                                delayedAnimation.value * width, 0, 0),
                            child: Bouncing(
                              onPress: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (BuildContext context) =>
                                          Query_Screen(),
                                    ));
                              },
                              child: const DashboardCard(
                                name: "Query",
                                imgpath: "query.png",
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

}
