import 'package:animations/animations.dart';
import 'package:eduction/Auth/pages/login.dart';
import 'package:eduction/Auth/pages/usercategories.dart';
import 'package:flutter/gestures.dart';
// google_fonts removed to avoid runtime network font fetch in offline/dev
import 'package:eduction/core/ui/Button.dart';
import 'package:eduction/core/ui/TextField.dart';
import 'package:eduction/core/ui/Text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Register extends ConsumerStatefulWidget {
  const Register({super.key});

  @override
  ConsumerState<Register> createState() => _RegisterState();
}

class _RegisterState extends ConsumerState<Register> {
  int _selectedTypeIndex = 0;
  final List<String> _userTypes = ['طالب', 'أستاذ', 'مستخدم عام'];
  final List<IconData> _userIcons = [
    Icons.school,
    Icons.person,
    Icons.account_circle,
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Banner area
            Container(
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
                            'إنشاء حساب جديد',
                            style: AppStyles.head.copyWith(
                              color: Colors.white,
                              fontSize: 32,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'قم بإنشاء حسابك وابدأ في رفع دروسك وإدارة طلابك بسهولة.',
                            style: AppStyles.light.copyWith(
                              color: Colors.white,
                            ),
                            textAlign: TextAlign.right,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Form area
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 12,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      SizedBox(
                        width: 170,
                        height: 50,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: Color(0xffFAFAFA),
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(color: Color(0xffFAFAFA)),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<int>(
                              value: _selectedTypeIndex,
                              icon: Icon(
                                Icons.arrow_drop_down,
                                color: Color(0xff6B7280),
                              ),
                              isExpanded: true,
                              dropdownColor: Colors.white,
                              borderRadius: BorderRadius.circular(24),
                              onChanged: (int? newIndex) {
                                if (newIndex != null)
                                  setState(() => _selectedTypeIndex = newIndex);
                              },
                              selectedItemBuilder: (context) =>
                                  _userTypes.asMap().entries.map((entry) {
                                    int i = entry.key;
                                    return Container(
                                      decoration: BoxDecoration(
                                        color: Color(0xff2967ED),
                                        borderRadius: BorderRadius.circular(30),
                                      ),
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 16,
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            _userIcons[i],
                                            color: Colors.white,
                                          ),
                                          SizedBox(width: 8),
                                          Text(
                                            _userTypes[i],
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 16,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  }).toList(),
                              items: _userTypes.asMap().entries.map((entry) {
                                int i = entry.key;
                                return DropdownMenuItem<int>(
                                  value: i,
                                  child: Row(
                                    children: [
                                      Icon(
                                        _userIcons[i],
                                        color: Color(0xff2967ED),
                                      ),
                                      SizedBox(width: 8),
                                      Text(
                                        _userTypes[i],
                                        style: TextStyle(
                                          color: Color(0xff2967ED),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 12),
                      Text(
                        'نوع المستخدم',
                        style: AppStyles.light.copyWith(
                          color: Color(0xff6B7280),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  CommonTextField(
                    hintText: 'الاسم الكامل',
                    width: 360,
                    height: 60,
                    fillColor: Color(0xffFAFAFA),
                    borderRadius: 30,
                    borderColor: Color(0xffFAFAFA),
                    prefixIcon: Icon(Icons.account_circle_outlined),
                  ),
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
                  SizedBox(height: 20),
                  CommonTextField(
                    hintText: 'تأكيد كلمة السر',
                    width: 360,
                    height: 60,
                    fillColor: Color(0xffFAFAFA),
                    borderRadius: 30,
                    borderColor: Color(0xffFAFAFA),
                    itpasswords: true,
                  ),
                  SizedBox(height: 10),
                ],
              ),
            ),

            Center(
              child: CommonButton(
                text: 'تسجيل الدخول',
                onPressed: () {
                  Navigator.of(context).push(
                    PageRouteBuilder(
                      transitionDuration: Duration(milliseconds: 500),
                      pageBuilder: (context, animation, secondaryAnimation) =>
                          Material(
                            color: Colors.transparent,
                            child: FadeThroughTransition(
                              animation: animation,
                              secondaryAnimation: secondaryAnimation,
                              child: Usercategories(),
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
            ),
            SizedBox(height: 8),
            Center(
              child: RichText(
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
                              transitionDuration: Duration(milliseconds: 500),
                              pageBuilder:
                                  (context, animation, secondaryAnimation) =>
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
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
