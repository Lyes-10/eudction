import 'package:animations/animations.dart';
import 'package:eduction/Auth/pages/newpssword.dart';
import 'package:eduction/core/ui/Button.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class Otppage extends ConsumerStatefulWidget {
  const Otppage({super.key});

  @override
  ConsumerState<Otppage> createState() => _OtppageState();
}

class _OtppageState extends ConsumerState<Otppage> {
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
                'asset/Reach_online_shoppers_as_they_browse_and_buy_-_Think_with_Google-removebg-preview 1.png',
              ),
            ),
            SizedBox(height: 20),
            Text(
              'التحقق من الرمز',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Color(0xff2967ED),
              ),
            ),
            SizedBox(height: 10),
            Text(
              'أدخل الرمز المكون من 4 أرقام الذي أرسلناه إلى بريدك الإلكتروني للتحقق من هويتك.',
              style: TextStyle(fontSize: 16, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),
            PinCodeTextField(
              appContext: context,
              length: 5,
              obscureText: false,
              animationType: AnimationType.fade,
              pinTheme: PinTheme(
                shape: PinCodeFieldShape.box,
                borderRadius: BorderRadius.circular(12),
                fieldHeight: 56,
                fieldWidth: 56,
                activeFillColor: Color(0xff2967ED),
                selectedFillColor: Color(0xffF5F9FF),
                inactiveFillColor: Color(0xffF5F9FF),
                activeColor: Color(0xff2967ED),
                selectedColor: Color(0xff2967ED),
                inactiveColor: Color(0xffF5F9FF),
                borderWidth: 2,
              ),
              cursorColor: Color(0xff2967ED),
              animationDuration: Duration(milliseconds: 300),
              enableActiveFill: true,
              keyboardType: TextInputType.number,
              onChanged: (value) {},
              onCompleted: (value) {
                // TODO: handle OTP complete
              },
            ),
            SizedBox(height: 30),
            CommonButton(
              text: 'تأكيد',
              onPressed: () {
                Navigator.of(context).push(
                  PageRouteBuilder(
                    transitionDuration: Duration(milliseconds: 500),
                    pageBuilder: (context, animation, secondaryAnimation) =>
                        Material(
                          color: Colors.transparent,
                          child: FadeScaleTransition(
                            animation: animation,
                            child: Newpssword(),
                          ),
                        ),
                  ),
                );
              },
              borderRadius: 20,
              background: Color(0xff2967ED),
            ),
            SizedBox(height: 10),
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: 'إعادة إرسال الرمز',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  TextSpan(
                    text: 'بعد 30 ثانية',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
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
