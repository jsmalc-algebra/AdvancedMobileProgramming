import 'package:flutter/material.dart';
import 'package:email_validator/email_validator.dart';
import 'package:mobile_development_project/app_colors.dart';
import 'package:mobile_development_project/factories.dart';
import 'package:mobile_development_project/screens/reset_password.dart';
import 'package:mobile_development_project/services/auth.dart';
import 'package:flutter/gestures.dart';
import 'singn_up.dart';
import 'home.dart';

class SignIn extends StatefulWidget {
  final bool loggedIn;

  const SignIn({
    super.key,
    required this.loggedIn
  });

  @override
  State<SignIn> createState() => _SignInState();
}
  
  class _SignInState extends State<SignIn> {

    final _formGLobalKey = GlobalKey<FormState>();
    final AuthService _auth = AuthService();
    final TextEditingController _emailController = TextEditingController();
    final TextEditingController _passwordController = TextEditingController();

    @override
  void initState() {
    super.initState();
    if(widget.loggedIn) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const NavigationExample())
          );
        }
      });
    }
  }

    @override
    Widget build(BuildContext context) {
      return Scaffold(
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

                              Image(image: AssetImage('app_assets/images/login_image.png')),

                              SizedBox(height: 10,),

                              Text(
                                  'Please sign in to your account.',
                                  style: textStyleBlueprint()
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
                                      return 'Wrong email format';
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
                                    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                                  ),

                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Password is required';
                                    }
                                    return null;
                                  },
                                ),
                              ),

                              Align(
                                alignment: Alignment.centerRight,
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 20, top: 8),
                                  child: GestureDetector(
                                    onTap: () {
                                      Navigator.of(context).push(
                                          MaterialPageRoute(builder: (_) => const ResetPassword())
                                      );
                                    },
                                    child: Text(
                                      'Forgot password?',
                                      style: TextStyle(
                                          color: AppColors.text,
                                          fontSize: 14
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                              const SizedBox(height: 50,),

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
                                        try {
                                          await _auth.login(_emailController.text, _passwordController.text);
                                          Navigator.of(context).push(
                                              MaterialPageRoute(builder: (_) => const NavigationExample())
                                          );
                                        } catch (e) {
                                          final message = e.toString().replaceFirst('Exception: ', '');
                                          ScaffoldMessenger.of(context).showSnackBar(
                                              snackBarBlueprint(message)
                                          );
                                        }
                                      }
                                    },
                                    borderRadius: BorderRadius.circular(20),
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(vertical: 15, horizontal: 30),
                                      child: Text(
                                        'Sign In',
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
                                    TextSpan(text: "Don't have an account? "),
                                    TextSpan(
                                      text: "Sign up",
                                      style: TextStyle(
                                        color: AppColors.secondary,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () {
                                          Navigator.of(context).push(
                                              MaterialPageRoute(builder: (_) => const SignUp())
                                          );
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
            ),
        ),
      );
  }
  }
