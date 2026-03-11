import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerceapp/checkpassword.dart';
import 'package:ecommerceapp/shared/colors.dart';
import 'package:ecommerceapp/shared/customtextfield.dart';
import 'package:ecommerceapp/shared/flushbar.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:email_validator/email_validator.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final _formKey = GlobalKey<FormState>();
  bool isObscure = true;
  final emailControler = TextEditingController();

  final passwordControler = TextEditingController();
  bool isLoading = false;
  final ageController = TextEditingController();
  final userNameController = TextEditingController();
//gggg
  Future<void> register() async {
    setState(() {
      isLoading = true;
    });

    try {
      UserCredential userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: emailControler.text.trim(),
            password: passwordControler.text,
          );

      String uid = userCredential.user!.uid;

      await FirebaseFirestore.instance.collection('users').doc(uid).set({
        'username': userNameController.text,
        'age': ageController.text,
        'email': emailControler.text.trim(),
      });
      if (!mounted) return;

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Account created successfully"),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
            duration: Duration(seconds: 2),
          ),
        );
      }

      Navigator.pop(context);
    } on FirebaseAuthException catch (e) {
      String message = "An error occurred";
      if (e.code == 'weak-password') {
        message = "The password provided is too weak.";
      } else if (e.code == 'email-already-in-use') {
        message = "The account already exists for that email.";
      } else if (e.code == 'invalid-email') {
        message = "The email is invalid.";
      }

      if (mounted) {
        showCustomFlushbar(context, message, success: false);
      }
    } catch (e) {
      if (mounted) {
        showCustomFlushbar(context, e.toString(), success: false);
      }
    }
    if (mounted) {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    super.dispose();
    emailControler.dispose();
    passwordControler.dispose();
    ageController.dispose();
    userNameController.dispose();
  }

  bool isPassword8Char = false;
  bool atLeast1Num = false;
  bool hasUpperCase = false;
  bool hasLowerCase = false;
  bool hasSpecialChar = false;

  void checkPassword(String password) {
    isPassword8Char = false;
    atLeast1Num = false;
    hasUpperCase = false;
    hasLowerCase = false;
    hasSpecialChar = false;

    setState(() {
      if (password.contains(RegExp(r'.{8,}'))) {
        isPassword8Char = true;
      }
      if (password.contains(RegExp(r'[0-9]'))) {
        atLeast1Num = true;
      }
      if (password.contains(RegExp(r'[A-Z]'))) {
        hasUpperCase = true;
      }
      if (password.contains(RegExp(r'[a-z]'))) {
        hasLowerCase = true;
      }
      if (password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
        hasSpecialChar = true;
      }
    });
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
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: SingleChildScrollView(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TextField(
                          controller: userNameController,
                          decoration: decorationForTextField.copyWith(
                            hintText: "User name",
                            suffixIcon: Icon(Icons.person_2),
                          ),
                          obscureText: false,
                          keyboardType: TextInputType.text,
                        ),
                        SizedBox(height: 40),
                        TextField(
                          controller: ageController,

                          decoration: decorationForTextField.copyWith(
                            hintText: "Age",
                            suffixIcon: Icon(Icons.calendar_month),
                          ),
                          obscureText: false,
                          keyboardType: TextInputType.number,
                        ),
                        SizedBox(height: 40),

                        TextFormField(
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
                          controller: emailControler,
                          decoration: decorationForTextField.copyWith(
                            hintText: "Email",
                            suffixIcon: Icon(Icons.email),
                          ),
                          obscureText: false,
                          keyboardType: TextInputType.emailAddress,
                        ),
                        SizedBox(height: 40),
                        TextFormField(
                          onChanged: (value) {
                            checkPassword(value);
                          },
                          validator: (value) {
                            if (!(isPassword8Char &&
                                atLeast1Num &&
                                hasUpperCase &&
                                hasLowerCase &&
                                hasSpecialChar)) {
                              return "Password does not meet requirements";
                            }

                            if (value == null || value.isEmpty) {
                              return "Password is required";
                            }
                            if (value.length < 8) {
                              return "Enter at least 8 characters";
                            }
                            return null;
                          },
                          autovalidateMode: AutovalidateMode.onUserInteraction,

                          controller: passwordControler,

                          decoration: decorationForTextField.copyWith(
                            hintText: "Password",
                            suffixIcon: IconButton(
                              onPressed: () {
                                setState(() {
                                  isObscure = !isObscure;
                                });
                              },
                              icon: isObscure
                                  ? Icon(Icons.visibility_off)
                                  : Icon(Icons.remove_red_eye),
                            ),
                          ),
                          obscureText: isObscure ? true : false,
                          keyboardType: TextInputType.text,
                        ),
                        SizedBox(height: 20),

                        Column(
                          children: [
                            buildPasswordCriteria(
                              "At least 8 characters",
                              isPassword8Char,
                            ),
                            const SizedBox(height: 8),
                            buildPasswordCriteria(
                              "At least 1 number",
                              atLeast1Num,
                            ),
                            const SizedBox(height: 8),
                            buildPasswordCriteria(
                              "Has Uppercase",
                              hasUpperCase,
                            ),
                            const SizedBox(height: 8),
                            buildPasswordCriteria(
                              "Has Lowercase",
                              hasLowerCase,
                            ),
                            const SizedBox(height: 8),
                            buildPasswordCriteria(
                              "Has special character",
                              hasSpecialChar,
                            ),
                          ],
                        ),
                        SizedBox(height: 40),

                        ElevatedButton.icon(
                          onPressed: () async {
                            if (_formKey.currentState!.validate()) {
                              await register();
                              if (!mounted) return;
                            } else {
                              showCustomFlushbar(
                                context,
                                "ERROR",
                                success: false,
                              );
                            }
                          },
                          icon: isLoading
                              ? const SizedBox.shrink()
                              : const Icon(Icons.login),
                          label: isLoading
                              ? const CircularProgressIndicator(
                                  color: Colors.white,
                                )
                              : const Text("Sign Up"),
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
                        SizedBox(height: 40),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              "Have an account?",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 14,
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: const Text(
                                " login",
                                style: TextStyle(fontWeight: FontWeight.w600),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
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
