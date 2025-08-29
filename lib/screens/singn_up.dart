import 'package:flutter/material.dart';
import 'package:email_validator/email_validator.dart';
import 'package:flutter_pw_validator/flutter_pw_validator.dart';
import 'package:mobile_development_project/app_colors.dart';
import 'package:flutter/gestures.dart';
import 'package:mobile_development_project/screens/verify_email.dart';
import '../services/auth.dart';
import '../factories.dart';


class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final _formGLobalKey = GlobalKey<FormState>();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  bool _passwordValidationPassed = false;
  final AuthService _auth = AuthService();


  @override
  Widget build(BuildContext context) {

    return Scaffold(
        appBar: appBarBlueprint('Register', context),
        resizeToAvoidBottomInset: true,
        body: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Container(
                  color: AppColors.background,
                  child: Column(
                    children: [
                      Form(
                          key: _formGLobalKey,
                          child: Column(

                            crossAxisAlignment: CrossAxisAlignment.center,

                            children: [
                              SizedBox(height: 50,),

                              FractionallySizedBox(
                                widthFactor: 0.5,
                                child: Image(
                                  image: AssetImage('app_assets/images/login_image.png'),
                                  fit: BoxFit.contain,
                                ),
                              ),

                              SizedBox(height: 10,),

                              Text(
                                  'Please create an account to continue.',
                                  style: TextStyle(color: AppColors.text, fontSize: 16, fontWeight: FontWeight.w600)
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
                                child:  TextFormField(
                                  keyboardType: TextInputType.emailAddress,
                                  controller: _emailController,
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

                              SizedBox(height: 20,),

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
                                  controller: _passwordController,
                                  obscureText: true,
                                  decoration: InputDecoration(
                                    hintText: 'Password',
                                    filled: true,
                                    fillColor: AppColors.background,
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(25),
                                      borderSide: BorderSide.none,
                                    ),
                                    contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                                  ),

                                  validator: (value){
                                    if (value == null || value.isEmpty) {
                                      return 'Please enter your password';
                                    }
                                    return null;
                                  },
                                ),
                              ),

                              SizedBox(height: 20,),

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
                                    controller: _confirmPasswordController,
                                    obscureText: true,
                                    decoration: InputDecoration(
                                      hintText: 'Confirm Password',
                                      filled: true,
                                      fillColor: AppColors.background,
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(25),
                                        borderSide: BorderSide.none,
                                      ),
                                      contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                                    ),
                                    validator: (value) {
                                      if (value != _passwordController.text) {
                                        return "Passwords do not match";
                                      }
                                      return null;
                                    }
                                ),
                              ),

                              const SizedBox(height: 50,),

                              FlutterPwValidator(
                                controller: _passwordController,
                                width: 0,
                                height: 0,
                                minLength: 8,
                                uppercaseCharCount: 2,
                                specialCharCount: 2,
                                onSuccess: () {
                                  setState(() {
                                    _passwordValidationPassed = true;
                                  });
                                },
                                onFail: () {
                                  setState(() {
                                    _passwordValidationPassed = false;
                                  });
                                },
                              ),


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
                                      if (_formGLobalKey.currentState!.validate() && _passwordValidationPassed) {
                                        await _auth.signUp(_emailController.text, _passwordController.text);
                                        Navigator.of(context).push(MaterialPageRoute(builder: (_) => const VerifyEmail()));
                                      }
                                      else if(_formGLobalKey.currentState!.validate() && !_passwordValidationPassed) {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          snackBarBlueprint('Password is not complex enough')
                                        );
                                      }
                                    },
                                    borderRadius: BorderRadius.circular(20),
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(vertical: 15, horizontal: 30),
                                      child: Text(
                                        'Sign up',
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

                              const SizedBox(height: 30,),

                              RichText(
                                text: TextSpan(
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: AppColors.text, // Default text color
                                  ),
                                  children: [
                                    TextSpan(text: "Already have an account? "),
                                    TextSpan(
                                      text: "Sign in",
                                      style: TextStyle(
                                        color: AppColors.secondary,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () {
                                          Navigator.of(context).pop();
                                        },
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ))
                    ],
                  ),
                ),
              ),
            )
        )
    );
}

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }
}





