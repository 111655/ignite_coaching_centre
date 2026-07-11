import 'package:flutter/material.dart';

import 'MainDrawer.dart';

class NavigationDrawer extends StatefulWidget {
  Map user_Data;
  NavigationDrawer({super.key,required this.user_Data});

  @override
  _NavigationDrawerState createState() => _NavigationDrawerState(user_Data);
}

class _NavigationDrawerState extends State<NavigationDrawer> {
  var ID;
  Map data ={};
  _NavigationDrawerState(this.data);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      elevation: 0,
      child: MainDrawer(user_data: data),
    );
  }
}
