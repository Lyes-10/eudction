import 'package:eduction/Auth/pages/register.dart';
import 'package:eduction/Home/pages/Home.dart';
import 'package:eduction/Home/pages_St/bottonNav_st.dart';
import 'package:eduction/core/ui/Button.dart';
import 'package:eduction/core/ui/Text_style.dart';
import 'package:eduction/core/ui/config/AppColor.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:page_transition/page_transition.dart';
import 'package:flutter/gestures.dart';
import 'package:eduction/Auth/pages/login.dart';
import 'package:animations/animations.dart';

class Start extends ConsumerStatefulWidget {
  const Start({super.key});

  @override
  ConsumerState<Start> createState() => _StartState();
}

class _StartState extends ConsumerState<Start> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                width: double.infinity,
                height: 300,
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
              Image.asset(
                'asset/Online_Education__training_courses__distance-removebg-preview 1.png',
                width: double.infinity,
                height: 240,
                fit: BoxFit.cover,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 12.0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 16),
                    RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'مرحبا بك',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).colorScheme.primary,
                              fontFamily: 'Droid Arabic Kufi',
                            ),
                          ),
                          TextSpan(
                            text: '  في منصتك التعليمية',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).colorScheme.onBackground,
                              fontFamily: 'Droid Arabic Kufi',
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
                                        child: BottomNavSt(),
                                      ),
                                    ),
                          ),
                        );
                      },
                      background: AppColor.primary,
                      width: double.infinity,
                      height: 60,
                      borderRadius: 20,
                    ),
                    SizedBox(height: 8),
                    RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: '  لديك حساب بالفعل ؟  ',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).colorScheme.onBackground,
                              fontFamily: 'Droid Arabic Kufi',
                            ),
                          ),
                          TextSpan(
                            text: ' سجل دخول',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).colorScheme.primary,
                              fontFamily: 'Droid Arabic Kufi',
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
                    SizedBox(height: 24),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
