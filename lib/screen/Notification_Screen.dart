
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../Services/Notification_service.dart';
import '../Services/send_notification_service.dart';
import '../Utils.dart';
import 'package:timeago/timeago.dart' as timeago;


class notification_screen extends StatefulWidget {
   notification_screen({super.key});

  @override
  State<notification_screen> createState() => _notification_screenState();
}

class _notification_screenState extends State<notification_screen> {
  NotificationService notificationService = NotificationService();
 ScrollController controller = ScrollController();
  final _formKey = GlobalKey<FormState>();
  var userEmail = FirebaseAuth.instance.currentUser?.email;
  var Email="";
  var Roles;
  var UserDate;
  final title_Controller = TextEditingController();
  final description_Controller = TextEditingController();
  bool loading = false;
  _notification_screenState(){
     Email = email().userEmail(userEmail);
    load_Data();
  }

  void load_Data()async{
    final DocumentSnapshot userDoc = await FirebaseFirestore.instance
        .collection("Email_Verification")
        .doc(Email)
        .get();

    var UserData = userDoc.get('Data');
    setState(() {
      Roles = UserData['Roles'];
      UserDate = UserData['Date'];
    });

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Notification",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25),),
        centerTitle: true,
        backgroundColor: Colors.blue,
       /* actions: [
          IconButton(
      onPressed: ()async{
        // GetServerKey getServerKey = GetServerKey();
        // String accessToken = await getServerKey.getServerKeyToken();
        // print(accessToken);
        await SendNotificationService.sendNotificationUsingApi(
            token: 'cZ3KxwYkQhytWXtiEoKKAS:APA91bFgjfuac0WrFyJIB33mG4DmHRGCWR5xOHiBJuUEGFRJ3o2RVoyVQ5-lkKjNjEign74LbQCqVgB4xvKF8eUZRDs5Pw03-JNN1LaehQ_qFrV8oax9eoM',
            title: "notification title",
            body: "notification body",
            data: {
              "screen" : "query"
            });
      },
      icon: Icon(Icons.send)),
           IconButton(
      onPressed: ()async{
        await SendNotificationService.sendNotificationUsingApi(
            token: 'eh7-XL4STmeejPmDJE7F3y:APA91bH9vGrshPw-vUAtxrUGc9KgVDU2L83B052daQtKWpDth2uEnjW-AUM6bw2x7W9dDMppLkFW2xWxhbxaacCSiy5R-qfd53YIrlw8-yBynnlk7ZNTsS0',
            title: "notification title",
            body: "notification body",
            data: {
              "screen" : "notification_Screen"
            });
      },
      icon: Icon(Icons.send)),
        ],*/
      ),
      body:StreamBuilder(
        stream: FirebaseFirestore.instance
            .collection('notification')
            .snapshots(),
        builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
          if (snapshot.hasError) {
            return const Center(
              child: Text("Error"),
            );
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CupertinoActivityIndicator(),
            );
          }

          if (snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text("No notifications found!"),
            );
          }

          if (snapshot.data != null && UserDate != null) {
            var snapshort_length = snapshot.data!.docs.length - 1;
            return ListView.builder(
              itemCount: snapshot.data!.docs.length,
              itemBuilder: (context, build_index) {
                int index = snapshort_length - build_index;
                String docId = snapshot.data!.docs[index].id;
                List userList = snapshot.data!.docs[index]["Data"]["user"];
                bool UserSeen = userList.contains(Email);
                var postDate = snapshot.data!.docs[index]["Data"]["timestamp"];
                DateTime Post_Date = DateTime.parse(postDate);
                DateTime User_Date = DateTime.parse(UserDate);
                bool dateCheck = Post_Date.isAfter(User_Date);
                if(snapshot.data!.docs[index]["Data"]["single_user"] == true &&
                    snapshot.data!.docs[index]["Data"]["user_email"] ==Email &&
                    dateCheck )
                  {
                    return GestureDetector(
                      onTap: () async {
                        if(UserSeen == false)
                        {
                          userList.add(Email);
                          Map Data = {
                            'title' : snapshot.data!.docs[index]["Data"]['title'],
                            'single_user': snapshot.data!.docs[index]["Data"]['single_user'],
                            'user_email':snapshot.data!.docs[index]["Data"]['user_email'],
                            'body' : snapshot.data!.docs[index]["Data"]['body'],
                            'timestamp' : snapshot.data!.docs[index]["Data"]['timestamp'],
                            'user' :userList
                          };
                          await FirebaseFirestore.instance
                              .collection('notification')
                              .doc(docId)
                              .update(
                            {
                              'Data': Data
                            },
                          );
                        }

                      },
                      child: Card(
                        color: UserSeen
                            ? Colors.white.withOpacity(0.3)
                            : Colors.green.withOpacity(0.3),
                        elevation: 5,
                        child: ListTile(
                          leading: CircleAvatar(
                            child: Icon(UserSeen
                                ? Icons.done
                                : Icons.notification_add),
                          ),
                          title: Text(snapshot.data!.docs[index]["Data"]['title'],
                            maxLines: 1,
                            style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold),),
                          subtitle: Text(snapshot.data!.docs[index]['Data']['body'],
                              maxLines: 3,
                              style: TextStyle(fontSize: 18)),
                          trailing: Text(timeago.format(Post_Date, locale: "en_short"),style: TextStyle(fontSize:15)),
                        ),
                      ),
                    );
                  }
                else if(dateCheck && snapshot.data!.docs[index]["Data"]["single_user"] == false){
                  return GestureDetector(
                    onTap: () async {
                      if(UserSeen == false)
                      {
                        userList.add(Email);
                        Map Data = {
                          'title' : snapshot.data!.docs[index]["Data"]['title'],
                          'single_user': snapshot.data!.docs[index]["Data"]['single_user'],
                          'user_email':snapshot.data!.docs[index]["Data"]['user_email'],
                          'body' : snapshot.data!.docs[index]["Data"]['body'],
                          'timestamp' : snapshot.data!.docs[index]["Data"]['timestamp'],
                          'user' :userList
                        };
                        await FirebaseFirestore.instance
                            .collection('notification')
                            .doc(docId)
                            .update(
                          {
                            'Data': Data
                          },
                        );
                      }

                    },
                    child: Card(
                      color: UserSeen
                          ? Colors.white.withOpacity(0.3)
                          : Colors.green.withOpacity(0.3),
                      elevation: 5,
                      child: ListTile(
                        leading: CircleAvatar(
                          child: Icon(UserSeen
                              ? Icons.done
                              : Icons.notification_add),
                        ),
                        title: Text(snapshot.data!.docs[index]["Data"]['title'],
                          maxLines: 1,
                          style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold),),
                        subtitle: Text(snapshot.data!.docs[index]['Data']['body'],
                            maxLines: 3,
                            style: TextStyle(fontSize: 18)),
                        trailing: Text(timeago.format(Post_Date, locale: "en_short"),style: TextStyle(fontSize:15)),
                      ),
                    ),
                  );
                }
                else{
                  return Container();
                }
              },
            );
          }

          return Container();
        },
      ),
      floatingActionButton: Roles == "Admin" ? FloatingActionButton(
        onPressed: () {
          showDialog<void>(
            context: context,
            barrierDismissible: false,
            // User must tap a button to close
            builder: (BuildContext context) {
              return AlertDialog(
                //title: const Text('Enter Details'),
                content: SingleChildScrollView(
                  child: Form(
                    key: _formKey,
                    child: ListBody(
                      children: <Widget>[
                        TextFormField(
                          controller: title_Controller,
                          keyboardType: TextInputType.multiline,
                          maxLines: 100,
                          minLines: 2,
                          expands: false,
                          decoration: const InputDecoration(
                            label: Text('Title'),
                            hintText: 'Type something.....',
                          ),
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Enter Title.';
                            }
                            return null;
                          },
                        ),
                        TextFormField(
                          controller: description_Controller,
                          keyboardType: TextInputType.multiline,
                          maxLines: 100,
                          minLines: 3,
                          expands: false,
                          decoration: const InputDecoration(
                            label: Text('Description'),
                            hintText: 'Type something.....',
                          ),
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Enter Description';
                            }
                            return null;
                          },
                        ),
                        // Add more TextFormField widgets as needed
                      ],
                    ),
                  ),
                ),
                actions: <Widget>[
                  TextButton(
                    child: const Text('Cancel'),
                    onPressed: () async{
                      title_Controller.clear();
                      description_Controller.clear();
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
                    child: const Text('Send'),
                    onPressed: () async {
                      if(_formKey.currentState!.validate())
                        {
                          setState(() {
                            loading = true;
                            SendNotification();
                          });
                          await SendNotificationService.sendNotificationForAllUserUsingApi(
                              title: title_Controller.text.toString(),
                              body: description_Controller.text.toString(),
                              data: {
                                "screen" : "notification"
                              });
                          title_Controller.clear();
                          description_Controller.clear();
                          Navigator.of(
                            context,
                          ).pop();
                        }

                    },
                  ),
                  //Navigator.push(context, MaterialPageRoute(builder: (BuildContext) => add_faculty_screen()));
                ],
              );
            },
          );
        },
        child: Icon(Icons.add,
          size: 30,
        ),
      ) : null,
    );
  }
  void SendNotification()async{
    DateTime now = DateTime.now();
    Map Data = {
      'title' : title_Controller.text.toString(),
      'body' : description_Controller.text.toString(),
      'single_user' : false,
      'user_email' :'',
      'timestamp' : DateTime.now().toString(),
      'user' :[]
    };
    await FirebaseFirestore.instance
        .collection('notification')
        .doc(now.microsecondsSinceEpoch.toString()).set(
      {
        'Data': Data
      },
    );

    setState(() {
      loading = false;
    });
  }
}
