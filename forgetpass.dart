import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class ForgetPassword extends StatelessWidget {
  const ForgetPassword({super.key});

  

  @override
  Widget build(BuildContext context) {
    TextEditingController emailController = TextEditingController();
  forgetpassword(String email) async{
    await FirebaseAuth.instance.sendPasswordResetEmail(
      email: email  );
    if(email ==''){
      ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Enter your email to reset your password')),
    );
    }
    else{
ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Password reset email sent')),
    );
    }
    
  }
    
    return Scaffold(
      appBar: AppBar(
        title: Text('Forget Password'),
      ),
      body: Center(
        child: Padding(padding: EdgeInsets.all(20.0),
        child: Column(
          children: [
            Text(
              'Enter your email to reset your password',
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 20),
            TextField(
              controller: emailController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Email',
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                forgetpassword(emailController.text.toString());
              },
              child: Text('Send Reset Link',style: TextStyle(color: Colors.blue),),
            ),
          ],
        ),
      ),
      ),
    );
  }
}