import 'package:ecommerceapp/shared/colors.dart';
import 'package:ecommerceapp/shared/customtextfield.dart';
import 'package:ecommerceapp/shared/flushbar.dart';
import 'package:email_validator/email_validator.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Resetpassword extends StatefulWidget {
  const Resetpassword({super.key});

  @override
  State<Resetpassword> createState() => _ResetpasswordState();
}

class _ResetpasswordState extends State<Resetpassword> {
  final emailControler = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool isLoading = false;

  Future<void> resetPass() async {
    setState(() {
      isLoading = true;
    });

    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(
        email: emailControler.text.trim(),
      );

      if (!mounted) return;

      showCustomFlushbar(context, "Password reset email sent successfully");
      
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;

      String message = "An error occurred";

      switch (e.code) {
        case 'user-not-found':
          message = "No account found with this email";
          break;
        case 'invalid-email':
          message = "Invalid email format";
          break;
        case 'too-many-requests':
          message = "Too many attempts, try again later";
          break;
        case 'network-request-failed':
          message = "Check your internet connection";
          break;
      }

      showCustomFlushbar(context, message, success: false);
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            height: double.infinity,
            width: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/img/back.png"),
                fit: BoxFit.cover,
              ),
            ),
          ),

          Container(color: const Color.fromARGB(99, 255, 255, 255)),
          SafeArea(
            child: Align(
              alignment: Alignment.topLeft,
              child: IconButton(
                padding: const EdgeInsets.all(16),
                icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),
          ),
          SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Enter your email to reset password",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                      SizedBox(height: 40),

                      TextFormField(
                        controller: emailControler,
                        validator: (email) {
                          if (email == null || email.isEmpty) {
                            return "Email is required";
                          }
                          if (!EmailValidator.validate(email)) {
                            return "Enter a valid email";
                          }
                          return null;
                        },
                        autovalidateMode: AutovalidateMode.onUserInteraction,

                        decoration: decorationForTextField.copyWith(
                          hintText: "Email",
                          suffixIcon: Icon(Icons.email),
                        ),
                      ),
                      SizedBox(height: 40),

                      ElevatedButton.icon(
                        onPressed: () async {
                          if (_formKey.currentState!.validate()) {
                            await resetPass();
                          } else {
                            showCustomFlushbar(
                              context,
                              "Enter your email crorrectly",
                              success: false,
                            );
                          }
                        },
                        icon: isLoading
                            ? const SizedBox.shrink()
                            : const Icon(Icons.password_outlined),
                        label: isLoading
                            ? const CircularProgressIndicator(
                                color: Colors.white,
                              )
                            : const Text("Reset Password"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: buttonGreen,
                          foregroundColor: Colors.white,
                          elevation: 4,
                          minimumSize: const Size(double.infinity, 52),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
