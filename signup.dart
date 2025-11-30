
import 'package:demo_prj/firebase.dart';
import 'package:demo_prj/uihelper.dart' show UiHelper;
import 'package:flutter/material.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {

  TextEditingController n01controller = TextEditingController();
  TextEditingController n02controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
        
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            UiHelper.CustomText(
              text: "Sign Up",
              height: 30,
              fontweight: FontWeight.bold,
            ),
            UiHelper.CustomTextField(
              controller: n01controller,
              tohide: false,
              text: "Email",
              textinputtype: TextInputType.multiline,
              textinputaction: TextInputAction.next
            ),
            SizedBox(height: 15),
            UiHelper.CustomTextField(
              controller: n02controller,
              tohide: false,
              text: "Password",
              textinputtype: TextInputType.multiline,
              textinputaction: TextInputAction.done,
            ),

            SizedBox(height: 30),
            SizedBox(
              height: 50,
              width: 300,
              child: ElevatedButton(
                onPressed: () {
                   createUserWithEmailandPassword(n01controller.text.toString(), n02controller.text.toString(),);
                   Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue, // Button color
                  foregroundColor: Colors.white, // Text color
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  textStyle: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 8, // Shadow depth
                ),
                child: Text('Sign Up'),
              ),
            ),
          ],
        ),
      )
      );
  }
}