import 'package:eduction/Auth/pages/register.dart';
import 'package:eduction/core/ui/Button.dart';
import 'package:eduction/core/ui/Text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:page_transition/page_transition.dart';
import 'package:flutter/gestures.dart';
import 'package:eduction/Auth/pages/login.dart';
import 'package:animations/animations.dart';

// Import your Login page

// Import for TapGestureRecognizer
// Import your Login page

class Start extends ConsumerStatefulWidget {
  const Start({super.key});

  @override
  ConsumerState<Start> createState() => _StartState();
}

class _StartState extends ConsumerState<Start> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            width: double.infinity,
            height: 300, // Set desired height
            child: Stack(
              children: [
                Positioned.fill(
                  child: Image.asset(
                    'asset/Rectangle 1113.png',
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned.fill(
                  child: Image.asset(
                    'asset/Rectangle 1112.png',
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Align(
              alignment: Alignment.topCenter,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    'asset/Online_Education__training_courses__distance-removebg-preview 1.png',
                    width: 332,
                    height: 249,
                    fit: BoxFit.cover,
                  ),
                  SizedBox(height: 16),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'مرحبا بك',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                        TextSpan(
                          text: '  في منصتك التعليمية',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    'تعلم بسهولة من التحضيري للثانوي، دورات، كتب، وأسئلة تفاعلية في مكان واحد',
                    style: AppStyles.light,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 24),
                  CommonButton(
                    text: 'ابدأ الآن',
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
                                      child: Register(),
                                    ),
                                  ),
                        ),
                      );
                    },
                    background: Color(0xff2967ED),
                    width: 349,
                    height: 60,
                    borderRadius: 20,
                  ),
                  SizedBox(height: 8),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: '  لديك حساب بالفعل ؟  ',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        TextSpan(
                          text: ' سجل دخول',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Navigator.of(context).push(
                                PageRouteBuilder(
                                  transitionDuration: Duration(
                                    milliseconds: 500,
                                  ),
                                  pageBuilder:
                                      (
                                        context,
                                        animation,
                                        secondaryAnimation,
                                      ) => Material(
                                        color: Colors.transparent,
                                        child: FadeScaleTransition(
                                          animation: animation,
                                          child: Login(),
                                        ),
                                      ),
                                ),
                              );
                            },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          // ...existing code...
        ],
      ),
    );
  }
}
