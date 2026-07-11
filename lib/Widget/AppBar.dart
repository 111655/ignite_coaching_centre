import 'package:badges/badges.dart' as badges;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Services/notification_controller.dart';
import '../screen/Notification_Screen.dart';
import 'package:get/get_core/src/get_main.dart';
// with PreferredSizeWidget
class CommonAppBar extends StatelessWidget implements PreferredSizeWidget{
  final String title;
  final bool menuenabled;
  final VoidCallback ontap;
  final String userEmail;
  final String UserDate;
   CommonAppBar({
    super.key,
    required this.title,
    required this.menuenabled,
    required this.ontap,
     required this.userEmail,
     required this.UserDate,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),
      ),
      leading: menuenabled == true
          ? IconButton(
        color: Colors.black,
        onPressed: ontap,
        icon: const Icon(
          Icons.menu,
        ),
      )
          : null,
      actions: [
        Obx((){
          final NotificationController notificationController = Get.put(NotificationController(userEmail,UserDate));
          return badges.Badge(
            badgeContent: Text('${notificationController.notificationCount.value}', style: TextStyle(color: Colors.white)),
            //position: badges.BadgePosition.topEnd(top: 0,end: 3),
            showBadge: notificationController.notificationCount.value > 0,
            child: InkWell(
              onTap: () {
                Get.to(() => notification_screen());
              },
              child: Image.asset(
                "assets/notification.png",
                width: 35,
              ),
            ),
          );
        }),

        const SizedBox(
          width: 15,
        ),
      ],
      centerTitle: true,
      backgroundColor: Colors.transparent,
      elevation: 0.0,
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => const Size.fromHeight(50);
}
