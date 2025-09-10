//Toast notification means it popups to show a particular notification we can think like a notification
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

void main() {
  runApp(MaterialApp(home: Toast()));
}

class Toast extends StatefulWidget {
  @override
  _ToastState createState() => _ToastState();
}

class _ToastState extends State<Toast> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("This is about Toast notification"),
      ),
      backgroundColor: const Color.fromARGB(255, 4, 51, 89),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
              Fluttertoast.showToast(msg: "this is Toast Notification",
              gravity: ToastGravity.TOP,
              backgroundColor: Colors.green,
              textColor: Colors.black,
              fontSize: 68,
              );



            // Fluttertoast.showToast(
            //   msg: "This is about Toast",
            // //  toastLength: Toast.LENGTH_SHORT, this is giving error it explains how long will it give how long does the notification should the notification stay
            //   gravity: ToastGravity.BOTTOM_RIGHT,//this tells where the notification should display
            //   backgroundColor: const Color.fromARGB(255, 190, 203, 214),
            //   textColor: Colors.black,
            //   fontSize: 16.0,
            // );
          },
          child: Text("Show Toast"), // ✅ fixed child
        ),
      ),
    );
  }
}
