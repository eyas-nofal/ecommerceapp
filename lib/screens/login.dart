import 'package:ecommerceapp/provider/googlesignin.dart';
import 'package:ecommerceapp/screens/register.dart';
import 'package:ecommerceapp/screens/resetpassword.dart';
import 'package:ecommerceapp/shared/colors.dart';
import 'package:ecommerceapp/shared/customtextfield.dart';
import 'package:ecommerceapp/shared/flushbar.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final emailControler = TextEditingController();

  final passwordControler = TextEditingController();
  bool isLoading = false;

  Future<void> login() async {
    setState(() {
      isLoading = true;
    });

    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailControler.text.trim(),
        password: passwordControler.text,
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Logged in successfully"),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
            duration: Duration(seconds: 2),
          ),
        );
      }
    } on FirebaseAuthException catch (e) {
      String message = "An error occurred";

      if (e.code == 'user-not-found' ||
          e.code == 'wrong-password' ||
          e.code == 'invalid-credential') {
        message = "Wrong email or password";
      } else if (e.code == 'invalid-email') {
        message = "Invalid email format";
      } else if (e.code == 'too-many-requests') {
        message = "Too many attempts, try again later";
      } else if (e.code == 'network-request-failed') {
        message = "Check your internet connection";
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
    emailControler.dispose();
    passwordControler.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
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
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextField(
                        controller: emailControler,
                        decoration: decorationForTextField.copyWith(
                          hintText: "Email",
                        ),
                        obscureText: false,
                        keyboardType: TextInputType.emailAddress,
                      ),
                      SizedBox(height: 40),
                      TextField(
                        controller: passwordControler,
                        decoration: decorationForTextField.copyWith(
                          hintText: "Password",
                        ),
                        obscureText: true,
                        keyboardType: TextInputType.emailAddress,
                      ),
                      SizedBox(height: 40),

                      ElevatedButton.icon(
                        onPressed: () async {
                          if (emailControler.text.isNotEmpty &&
                              passwordControler.text.isNotEmpty) {
                            await login();
                            await Future.delayed(
                              const Duration(milliseconds: 500),
                            );
                          } else {
                            showCustomFlushbar(
                              context,
                              "Please fill in all fields",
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
                            : const Text("Login"),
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
                      SizedBox(height: 30),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Resetpassword(),
                            ),
                          );
                        },
                        child: const Text(
                          "Forgot password?",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            "Don't have an account?",
                            style: TextStyle(color: Colors.grey, fontSize: 14),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Register(),
                                ),
                              );
                            },
                            child: const Text(
                              " Sign Up",
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 50,
                        child: Row(
                          children: [
                            Expanded(
                              child: Divider(
                                thickness: 0.7,
                                color: Colors.green,
                              ),
                            ),
                            Text("OR"),
                            Expanded(
                              child: Divider(
                                thickness: 0.7,
                                color: Colors.green,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 30),
                      GestureDetector(
                        onTap: () async {
                          await Provider.of<GoogleSignInProvider>(
                            context,
                            listen: false,
                          ).googleLogin();

                          if (mounted &&
                              FirebaseAuth.instance.currentUser != null) {
                          }
                        },
                        child: Container(
                          width: 64,
                          height: 64,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 8,
                                offset: Offset(0, 3),
                              ),
                            ],
                          ),
                          alignment: Alignment.center,
                          child: SvgPicture.asset(
                            "assets/icons/google.svg",
                            width: 40,
                            height: 40,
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
