import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sample_project/auth/forgot_screen.dart';
import 'package:flutter_sample_project/auth/signup_screen.dart';
import 'package:flutter_sample_project/homeScreen.dart/first_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  FirebaseAuth auth = FirebaseAuth.instance;

  bool loading = false;

  void loginNow() async {
    setState(() {
      loading = true;
    });

    try {
      await auth.signInWithEmailAndPassword(
        email: emailController.text,
        password: passwordController.text,
      );

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => FirstScreen()),
        (value) => false,
      ); // MaterialPageRoute
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString()))); // SnackBar
    } finally {
      setState(() {
        loading = false;
      });
    }
  }

  bool hidePassword = true;

  String? emailValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Email is required";
    }

    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

    if (!emailRegex.hasMatch(value.trim())) {
      return "Enter a valid email";
    }

    return null;
  }

  String? passwordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return "Password is required";
    }

    if (value.length < 8) {
      return "Password must be at least 8 characters";
    }

    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return "Add at least one uppercase letter";
    }

    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return "Add at least one number";
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 2, 2, 33),

      body: SafeArea(
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,

          child: SizedBox(
            height: MediaQuery.of(context).size.height,

            child: Column(
              children: [
                Expanded(
                  flex: 1,

                  child: Container(
                    width: double.infinity,
                    color: const Color.fromARGB(255, 2, 2, 33),

                    child: Padding(
                      padding: EdgeInsets.all(15),

                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,

                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Row(
                            children: [
                              Icon(Icons.travel_explore, color: Colors.blue),

                              SizedBox(width: 5),

                              Text(
                                "Voyago",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 25,
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 15),

                          Text(
                            "Welcome back",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 27,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          Text(
                            "Sign in to continue exploring the world",
                            style: TextStyle(color: Colors.grey, fontSize: 13),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                Expanded(
                  flex: 2,

                  child: Container(
                    width: double.infinity,

                    decoration: BoxDecoration(
                      color: Colors.white,

                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(30),
                        topRight: Radius.circular(30),
                      ),
                    ),

                    child: Padding(
                      padding: EdgeInsets.all(25),

                      child: Form(
                        key: formKey,

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Text(
                              "Email",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),

                            SizedBox(height: 10),

                            TextFormField(
                              controller: emailController,

                              validator: emailValidator,

                              keyboardType: TextInputType.emailAddress,

                              decoration: InputDecoration(
                                filled: true,

                                fillColor: Colors.grey[200],

                                hintText: "abc@gmail.com",

                                prefixIcon: Icon(Icons.email_outlined),

                                border: OutlineInputBorder(
                                  borderSide: BorderSide.none,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ),

                            SizedBox(height: 20),

                            Text(
                              "Password",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),

                            SizedBox(height: 10),

                            TextFormField(
                              controller: passwordController,

                              validator: passwordValidator,

                              keyboardType: TextInputType.visiblePassword,

                              obscureText: hidePassword,

                              decoration: InputDecoration(
                                hintText: "Enter your password",
                                filled: true,

                                fillColor: Colors.grey[200],

                                prefixIcon: Icon(Icons.lock_outline),

                                suffixIcon: IconButton(
                                  icon: Icon(
                                    hidePassword
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                  ),

                                  onPressed: () {
                                    setState(() {
                                      hidePassword = !hidePassword;
                                    });
                                  },
                                ),

                                border: OutlineInputBorder(
                                  borderSide: BorderSide.none,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ),

                            Align(
                              alignment: Alignment.centerRight,

                              child: TextButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          ForgotPasswordScreen(),
                                    ),
                                  );
                                },

                                child: Text(
                                  "Forgot password?",
                                  style: TextStyle(
                                    color: Color.fromARGB(255, 2, 36, 64),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),

                            SizedBox(height: 10),

                            Container(
                              width: double.infinity,

                              height: 50,

                              decoration: BoxDecoration(
                                color: Color.fromARGB(255, 2, 2, 33),

                                borderRadius: BorderRadius.circular(10),
                              ),

                              child: TextButton(
                                onPressed: () {
                                  if (formKey.currentState!.validate()) {
                                    loginNow();
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text("Login Successful"),
                                      ),
                                    );
                                  }
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => FirstScreen(),
                                    ),
                                  );
                                },

                                child: Text(
                                  "Log in",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ),

                            SizedBox(height: 20),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,

                              children: [
                                Text("Don't have an account?"),

                                TextButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => SignupScreen(),
                                      ),
                                    );
                                  },

                                  child: Text(
                                    "Sign Up",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Color.fromARGB(255, 2, 36, 64),
                                    ),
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
