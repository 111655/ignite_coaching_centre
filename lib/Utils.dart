
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
class Utils {
  void toastMessage(String massage) {

    Fluttertoast.showToast(
      msg: massage,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 2,
      backgroundColor: Colors.blue,
      textColor: Colors.white,
      fontSize: 18.0,

    );
  }
}

class email {
  var _userEmail = '';

  String userEmail(var Email) {
    var len1 = Email.length;
    var uplen = len1! - 10;
    for (int i = 0; i < uplen; i++) {
      _userEmail = _userEmail + Email![i];
    }
    return _userEmail;
  }
}


/*class CheckUserRoles {
  void check(var _Roles, BuildContext context) {
    if (_Roles == 'Student') {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => Home_page_Screen()));
    } else if (_Roles == 'Teachers_Faculty') {
      Navigator.push(context,
          MaterialPageRoute(builder: (context) => Home_page_Screen()));
    } else if (_Roles == 'Director') {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => Home_page_Screen()));
    } else if (_Roles == 'Others') {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => Home_page_Screen()));
    }
  }
}*/

