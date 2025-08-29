import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../app_colors.dart';
import '../factories.dart';
import '../services/auth.dart';

class ResetPasswordEmail extends StatefulWidget{
  final dynamic email;

  const ResetPasswordEmail({
    super.key,
    this.email
  });

  @override
  State<StatefulWidget> createState() => _ResetPasswordEmailState();
  
  

}

class _ResetPasswordEmailState extends State<ResetPasswordEmail>{
  final AuthService _auth = AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBarBlueprint('Reset Password', context),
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
                            'Please check your inbox and reset your password.',
                            style: textStyleBlueprint()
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
                                await _auth.resetPassword(widget.email);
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