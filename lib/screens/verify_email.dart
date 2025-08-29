import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:mobile_development_project/app_colors.dart';
import 'package:mobile_development_project/factories.dart';

import '../services/auth.dart';

class VerifyEmail extends StatefulWidget {
  const VerifyEmail({super.key});

  @override
  State<StatefulWidget> createState() => _VerifyEmailState();

}

class _VerifyEmailState extends State<VerifyEmail> {
  final AuthService _auth = AuthService();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _auth.emailAuthentication();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBarBlueprint('Verify email', context),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Container(
          color: AppColors.background,
          child: Center(
            child: Column(
              children: [
                Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image(image: AssetImage('app_assets/images/mail_sent.png')),

                        SizedBox(height: 10,),

                        Text(
                            'Please check your inbox and verify your email address.',
                            style: TextStyle(color: AppColors.text, fontSize: 16, fontWeight: FontWeight.w600)
                        )
                      ],
                ),
                ),

                Padding(
                  padding: EdgeInsets.only(bottom: 100),
                  child: RichText(
                    text: TextSpan(
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColors.text, // Default text color
                      ),
                      children: [
                        TextSpan(text: "Didn't receive an email? "),
                        TextSpan(
                          text: "Resend",
                          style: TextStyle(
                            color: AppColors.secondary,
                            fontWeight: FontWeight.w600,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () async {
                              await _auth.emailAuthentication();
                              ScaffoldMessenger.of(context).showSnackBar(
                                snackBarBlueprint('Email resent')
                              );
                            },
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          )
        ),
      ),
    );
  }
}