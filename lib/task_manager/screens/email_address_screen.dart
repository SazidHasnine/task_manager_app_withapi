import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:task_manager_app_with_api/task_manager/screens/login_screen.dart';
import 'package:task_manager_app_with_api/task_manager/widget/screen_bg.dart';

class EmailAddressScreen extends StatefulWidget {
  const EmailAddressScreen({super.key});

  @override
  State<EmailAddressScreen> createState() => _EmailAddressScreenState();
}

class _EmailAddressScreenState extends State<EmailAddressScreen> {
  void onTapLogin() {
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const LoginScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenBG(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 150),

              Text(
                'Your Email Address',
                style: Theme.of(context).textTheme.titleLarge,
              ),

              const SizedBox(height: 25),

              const Text(
                'A 6 digit verification code will be sent to your email address',
                style: TextStyle(color: Colors.grey),
              ),

            SizedBox(height: 10,),

            TextFormField(
              decoration: InputDecoration(
                hintText: 'Email',
              ),
            ),

            SizedBox(height: 20,),

            FilledButton(
                onPressed: (){},
                child: Icon(Icons.arrow_circle_right_outlined)
            ),

            SizedBox(height: 35,),

            Center(
              child: RichText(text: TextSpan(
                text: "Have account?",
                style: TextStyle(
                  color: Colors.black,
                ),
                children: [
                  TextSpan(
                    text: "  Sign in",
                    style: TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),

                    recognizer: TapGestureRecognizer()..onTap = onTapLogin,
                  ),
                ],
              )),
            ),
          ],
        ),
      )),
    );
  }
}
