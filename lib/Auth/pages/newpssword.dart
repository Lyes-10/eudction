import 'package:animations/animations.dart';
import 'package:eduction/Auth/pages/login.dart' show Login;
import 'package:eduction/core/ui/Button.dart';
import 'package:eduction/core/ui/TextField.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';

class Newpssword extends ConsumerStatefulWidget {
  const Newpssword({super.key});

  @override
  ConsumerState<Newpssword> createState() => _NewpsswordState();
}

class _NewpsswordState extends ConsumerState<Newpssword> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: EdgeInsets.only(right: 20, left: 20, top: 50),
        child: Column(
          children: [
            Align(
              alignment: Alignment.topLeft,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: Color(0xffF0F4FF),
                ),
                child: IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.arrow_back, color: Color(0xff2967ED)),
                ),
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                'إنشاء كلمة مرور جديدة',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff2967ED),
                ),
              ),
            ),
            SizedBox(height: 10),
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                'قم باعادة تعيين كلمة المرور  الخاصة بك.',
                style: TextStyle(fontSize: 16, color: Colors.black),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 30),
            Align(
              alignment: Alignment.center,
              child: Column(
                children: [
                  CommonTextField(
                    hintText: 'كلمة المرور الجديدة',
                    fillColor: Color(0xffFAFAFA),
                    borderColor: Color(0xffFAFAFA),
                    prefixIcon: Icon(Icons.lock_outline, color: Colors.black),
                    borderRadius: 20,
                  ),
                  SizedBox(height: 20),
                  CommonTextField(
                    hintText: 'تأكيد كلمة المرور',
                    fillColor: Color(0xffFAFAFA),
                    borderColor: Color(0xffFAFAFA),
                    prefixIcon: Icon(Icons.lock_outline, color: Colors.black),
                    borderRadius: 20,
                  ),
                  SizedBox(height: 50),
                  CommonButton(
                    text: 'إعادة تعيين كلمة المرور',
                    onPressed: () {
                      Navigator.of(context).push(
                        PageRouteBuilder(
                          transitionDuration: Duration(milliseconds: 500),
                          pageBuilder:
                              (context, animation, secondaryAnimation) =>
                                  Material(
                                    color: Colors.transparent,
                                    child: FadeScaleTransition(
                                      animation: animation,
                                      child: Passwrdchanged(),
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
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Passwrdchanged extends ConsumerStatefulWidget {
  const Passwrdchanged({super.key});

  @override
  ConsumerState<Passwrdchanged> createState() => _PasswrdchangedState();
}

class _PasswrdchangedState extends ConsumerState<Passwrdchanged> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: EdgeInsets.only(right: 20, left: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(child: Image.asset('asset/mdi_password-check.png')),
            SizedBox(height: 20),
            Text(
              'تم تغيير كلمة المرور بنجاح',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Color(0xff2967ED),
              ),
            ),
            SizedBox(height: 10),
            Text(
              'لقد تم تغيير كلمة المرور الخاصة بك بنجاح. يمكنك الآن تسجيل الدخول باستخدام كلمة المرور الجديدة.',
              style: TextStyle(fontSize: 16, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 30),
            CommonButton(
              text: 'تسجيل الدخول',
              onPressed: () {
                Navigator.of(context).push(
                  PageRouteBuilder(
                    transitionDuration: Duration(milliseconds: 500),
                    pageBuilder: (context, animation, secondaryAnimation) =>
                        Material(
                          color: Colors.transparent,
                          child: FadeScaleTransition(
                            animation: animation,
                            child: Login(),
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
          ],
        ),
      ),
    );
  }
}
