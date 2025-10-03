import 'package:animations/animations.dart';
import 'package:eduction/Auth/pages/login.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';

class Congration extends ConsumerStatefulWidget {
  const Congration({super.key});

  @override
  ConsumerState<Congration> createState() => _CongrationState();
}

class _CongrationState extends ConsumerState<Congration> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: EdgeInsets.only(right: 20, left: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(child: Image.asset('asset/Mask group.png')),
            SizedBox(height: 20),
            Text(
              'تم إنشاء حسابك بنجاح',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Color(0xff2967ED),
              ),
            ),
            SizedBox(height: 10),
            Text(
              'مرحبًا بك أستاذنا العزيز 👨‍🏫، يمكنك الآن البدء في إعداد موادك وإدارة أقسامك.',
              style: TextStyle(fontSize: 16, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'رحلة التعلم تبدأ الآن',
              style: TextStyle(fontSize: 15, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () {
                       Navigator.of(context).push(
                        PageRouteBuilder(
                          transitionDuration: Duration(milliseconds: 500),
                          pageBuilder:
                              (context, animation, secondaryAnimation) =>
                                  Material(
                                    color: Colors.transparent,
                                    child: FadeThroughTransition(
                                      animation: animation,
                                      secondaryAnimation: secondaryAnimation,
                                      child: Login(),
                                    ),
                                  ),
                        ),
                      );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xff2967ED),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: Text(
                  'الانتقال إلى الصفحة الرئيسية',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
