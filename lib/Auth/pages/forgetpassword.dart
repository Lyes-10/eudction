import 'package:animations/animations.dart';
import 'package:eduction/Auth/pages/otppage.dart';
import 'package:eduction/core/ui/Button.dart';
import 'package:eduction/core/ui/TextField.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';

class Forgetpassword extends ConsumerStatefulWidget {
  const Forgetpassword({super.key});

  @override
  ConsumerState<Forgetpassword> createState() => _ForgetpasswordState();
}

class _ForgetpasswordState extends ConsumerState<Forgetpassword> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: EdgeInsets.only(right: 20, left: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(
              child: Image.asset(
                'asset/Guy_with_key_about_to_unlock_the_phone_Illustration-removebg-preview 1.png',
              ),
            ),
            SizedBox(height: 20),
            Text(
              'نسيت كلمة المرور',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Color(0xff2967ED),
              ),
            ),
            SizedBox(height: 10),
            Text(
              'لا تقلق! أدخل بريدك الإلكتروني وسنرسل لك رابطًا لإعادة تعيين كلمة المرور الخاصة بك.',
              style: TextStyle(fontSize: 16, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),
            CommonTextField(
              hintText: 'البريد الإلكتروني',
              fillColor: Color(0xffFAFAFA),
              borderColor: Color(0xffFAFAFA),
              prefixIcon: Icon(Icons.email_outlined, color: Colors.black),
              borderRadius: 20,
            ),
            SizedBox(height: 30),
            CommonButton(
              text: 'إرسال الرمز',
              onPressed: () {
                Navigator.of(context).push(
                  PageRouteBuilder(
                    transitionDuration: Duration(milliseconds: 500),
                    pageBuilder: (context, animation, secondaryAnimation) =>
                        Material(
                          color: Colors.transparent,
                          child: FadeScaleTransition(
                            animation: animation,
                            child: Otppage(),
                          ),
                        ),
                  ),
                );
              },
              background: Color(0xff2967ED),
              borderRadius: 20,
              width: 330,
              height: 56,
            ),
            SizedBox(height: 10),
            Text(
              'او عن طريق رقم الهاتف ',
              style: TextStyle(fontSize: 15, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
