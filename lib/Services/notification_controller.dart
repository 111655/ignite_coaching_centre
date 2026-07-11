import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:ignite_android/Utils.dart';

class NotificationController extends GetxController{
  var notificationCount = 0.obs;
  var SeenCount = 0;
  var UserEmail;
  var UserDate;
  NotificationController(var Email, var userDate){
    UserEmail = Email;
    UserDate = userDate;
  }
  @override
  void onInit() {
    super.onInit();
    fetchNotificationCount();
  }
  
  void fetchNotificationCount(){
    var short_email = email().userEmail(UserEmail);
    DateTime dateTime = DateTime.parse(UserDate);

    FirebaseFirestore.instance
        .collection('notification')
        .snapshots()
        .listen((snapshot){
           var data = snapshot.docs;
           var length = snapshot.docs.length - 1;
           SeenCount = 0;
           for(int i = 0; i<=length;i++){
             var data2 = data[i].data();
             var PostDate = DateTime.parse(data2['Data']['timestamp']);
             bool dateCheck = PostDate.isAfter(dateTime);
             List email_list = data2['Data']['user'];
             if( email_list.contains(short_email))
               {
                  continue;
               }
             else if(data2['Data']['single_user'] == true && data2['Data']['user_email'] == short_email && dateCheck)
               {
                 SeenCount++;
               }
             else if(dateCheck && data2['Data']['single_user'] == false)
               {
                 SeenCount++;
               }
           }
           notificationCount.value= SeenCount;
           update();
    });
  }
}
