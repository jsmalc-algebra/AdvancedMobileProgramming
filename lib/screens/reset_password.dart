import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:mobile_development_project/app_colors.dart';
import 'package:mobile_development_project/factories.dart';
import 'package:mobile_development_project/screens/reset_pasword_email.dart';

import '../services/auth.dart';

class ResetPassword extends StatefulWidget{
  const ResetPassword({super.key});

  @override
  State<StatefulWidget> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword>{
  final AuthService _auth = AuthService();
  final TextEditingController _emailController = TextEditingController();
  final _formGLobalKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
   return Scaffold(
     appBar: appBarBlueprint('Reset Password', context),
     body: SafeArea(
         child: SingleChildScrollView(
           child: Padding(
             padding: const EdgeInsets.all(16),
             child: Container(
               color: AppColors.background,
               child: Column(

                 crossAxisAlignment: CrossAxisAlignment.center,

                 children: [
                   Form(
                     key: _formGLobalKey,
                     child: Column(
                       children: [
                         SizedBox(height: 50,),

                         Image(image: AssetImage('app_assets/images/reset_password_email.png')),

                         SizedBox(height: 20,),

                         Text(
                           'Please enter your email address to reset your password.',
                           style: textStyleBlueprint(),
                         ),

                         SizedBox(height: 30,),

                         Container(
                           decoration: BoxDecoration(
                               borderRadius: BorderRadius.circular(25),
                               boxShadow: [
                                 BoxShadow(
                                   color: Colors.black.withValues(alpha: 0.2),
                                   blurRadius: 12,
                                   offset: Offset(0, 6),
                                   spreadRadius: 2,
                                 )
                               ]
                           ),
                           child: TextFormField(
                             controller: _emailController,
                             keyboardType: TextInputType.emailAddress,
                             decoration: InputDecoration(
                               hintText: 'Email',
                               filled: true,
                               fillColor: AppColors.background,
                               border: OutlineInputBorder(
                                 borderRadius: BorderRadius.circular(25),
                                 borderSide: BorderSide.none,
                               ),
                               contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                             ),

                             validator: (value) {
                               if (value == null || value.isEmpty) {
                                 return 'Email is required';
                               }
                               if (!EmailValidator.validate(value)) {
                                 return 'Please enter a valid email address';
                               }
                               return null;
                             },
                           ),
                         ),

                         const SizedBox(height: 40,),

                         Container(
                           width: double.infinity,
                           decoration: BoxDecoration(
                             gradient: LinearGradient(
                               colors: [AppColors.primary, AppColors.secondary],
                               begin: Alignment.topLeft,
                               end: Alignment.bottomRight,
                             ),
                             borderRadius: BorderRadius.circular(20),
                           ),
                           child: Material(
                             color: Colors.transparent,
                             child: InkWell(
                               onTap: () async {
                                 if (_formGLobalKey.currentState!.validate()) {
                                   await _auth.resetPassword(_emailController.text);

                                   ScaffoldMessenger.of(context).showSnackBar(
                                       snackBarBlueprint('Verification email sent.')
                                   );

                                   await Future.delayed(const Duration(seconds: 4));

                                   Navigator.of(context).push(
                                       MaterialPageRoute(builder: (_) => ResetPasswordEmail(email: _emailController.text,) )
                                   );
                                 }
                               },
                               borderRadius: BorderRadius.circular(20),
                               child: Padding(
                                 padding: EdgeInsets.symmetric(vertical: 15, horizontal: 30),
                                 child: Text(
                                   'Reset Password',
                                   style: TextStyle(
                                       color: AppColors.background,
                                       fontSize: 16,
                                       fontWeight: FontWeight.w600
                                   ),
                                   textAlign: TextAlign.center,
                                 ),
                               ),
                             ),
                           ),
                         ),
                       ],
                     ),
                   )
                 ],
               ),
             ),
           ),
         )
     )
   );
  }
}