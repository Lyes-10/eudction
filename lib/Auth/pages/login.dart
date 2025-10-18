import 'package:animations/animations.dart';
import 'package:eduction/Auth/pages/forgetpassword.dart';
import 'package:eduction/Auth/pages/register.dart';
import 'package:eduction/Home/pages_St/Home_st.dart';
import 'package:eduction/Home/pages_St/bottonNav_st.dart';
import 'package:eduction/core/ui/Button.dart';
import 'package:eduction/core/ui/TextField.dart';
import 'package:eduction/core/ui/Text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Login extends ConsumerStatefulWidget {
  const Login({super.key});

  @override
  ConsumerState<Login> createState() => _LoginState();
}

class _LoginState extends ConsumerState<Login> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            width: double.infinity,
            height: 400, // Set desired height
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
                Positioned(
                  right: MediaQuery.of(context).size.width * 0.1,
                  bottom: MediaQuery.of(context).size.height * 0.1,
                  child: Container(
                    margin: EdgeInsets.only(left: 20, top: 30),
                    constraints: BoxConstraints(maxWidth: 300),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'تسجيل الدخول',
                          style: GoogleFonts.poppins(
                            textStyle: AppStyles.head.copyWith(
                              color: Colors.white,
                              fontSize: 32,
                            ),
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'مرحبًا بك أستاذ 👋، أدخل معلوماتك باش تكمل وتستفاد من كامل محتويات المنصة',
                          style: AppStyles.light.copyWith(color: Colors.white),
                          textAlign: TextAlign.right,
                          softWrap: true,
                        ),
                      ],
                    ),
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
                  SizedBox(height: 30),
                  CommonTextField(
                    hintText: 'بريد إلكتروني / رقم الهاتف',
                    width: 360,
                    height: 60,
                    fillColor: Color(0xffFAFAFA),
                    borderRadius: 30,
                    borderColor: Color(0xffFAFAFA),
                  ),
                  SizedBox(height: 20),
                  CommonTextField(
                    hintText: 'كلمة السر',
                    width: 360,
                    height: 60,
                    fillColor: Color(0xffFAFAFA),
                    borderRadius: 30,
                    borderColor: Color(0xffFAFAFA),
                    itpasswords: true,
                  ),
                  SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      padding: EdgeInsets.only(left: 20),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.of(context).push(
                            PageRouteBuilder(
                              transitionDuration: Duration(milliseconds: 500),
                              pageBuilder:
                                  (context, animation, secondaryAnimation) =>
                                      Material(
                                        color: Colors.transparent,
                                        child: FadeScaleTransition(
                                          animation: animation,
                                          child: Forgetpassword(),
                                        ),
                                      ),
                            ),
                          );
                        },
                        child: Text(
                          'نسيت كلمة السر؟',
                          style: AppStyles.light.copyWith(
                            color: Color(0xff6B7280),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 24),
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
                          child: BottomNavSt(),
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

          GestureDetector(
            onTap: () {
              Navigator.of(context).push(
                PageRouteBuilder(
                  transitionDuration: Duration(milliseconds: 500),
                  pageBuilder: (context, animation, secondaryAnimation) =>
                      Material(
                        color: Colors.transparent,
                        child: FadeScaleTransition(
                          animation: animation,
                          child: Register(),
                        ),
                      ),
                ),
              );
            },
            child: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: 'ليس لدي حساب ؟ ',
                    style: AppStyles.light.copyWith(color: Color(0xff6B7280)),
                  ),
                  TextSpan(
                    text: ' أنشاء حساب جديد',
                    style: AppStyles.light.copyWith(
                      color: Color(0xff2967ED),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 50),
          // ...existing code...
        ],
      ),
    );
  }
}
