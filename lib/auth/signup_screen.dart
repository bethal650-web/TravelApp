import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sample_project/auth/login_screen.dart';
import 'package:flutter_sample_project/homeScreen.dart/first_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  FirebaseAuth auth = FirebaseAuth.instance;
  bool loading = false;
  void registerNow() async {
    setState(() {
      loading = true;
    });
    try {
      await auth.createUserWithEmailAndPassword(
        email: emailController.text,
        password: passwordController.text,
      );
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => FirstScreen()),
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      setState(() {
        loading = false;
      });
    }
  }

  bool hidePassword = true;
  bool hideConfirmPassword = true;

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
      return "Password must be 8 characters";
    }

    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return "Add uppercase letter";
    }

    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return "Add number";
    }

    return null;
  }

  String? confirmPasswordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return "Confirm password is required";
    }

    if (value != passwordController.text) {
      return "Password does not match";
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 2, 2, 33),

      body: loading
          ? Center(child: CircularProgressIndicator())
          : SafeArea(
              child: SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,

                child: SizedBox(
                  height: MediaQuery.of(context).size.height,

                  child: Column(
                    children: [
                      Expanded(
                        flex: 1,

                        child: Container(
                          width: double.infinity,

                          color: Color.fromARGB(255, 2, 2, 33),

                          child: Padding(
                            padding: EdgeInsets.all(15),

                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,

                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      Icons.travel_explore,
                                      color: Colors.blue,
                                    ),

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
                                  "Create an account",

                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 27,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                Text(
                                  "Sign up to continue exploring the world",

                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 13,
                                  ),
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
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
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

                                  SizedBox(height: 10),

                                  Text(
                                    "Password",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  SizedBox(height: 10),

                                  TextFormField(
                                    controller: passwordController,

                                    validator: passwordValidator,

                                    obscureText: hidePassword,

                                    decoration: InputDecoration(
                                      filled: true,

                                      fillColor: Colors.grey[200],

                                      hintText: "Enter password",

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

                                  SizedBox(height: 10),

                                  Text(
                                    "Confirm Password",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  SizedBox(height: 10),

                                  TextFormField(
                                    controller: confirmPasswordController,

                                    validator: confirmPasswordValidator,

                                    obscureText: hideConfirmPassword,

                                    decoration: InputDecoration(
                                      filled: true,

                                      fillColor: Colors.grey[200],

                                      hintText: "Confirm password",

                                      prefixIcon: Icon(Icons.lock_outline),

                                      suffixIcon: IconButton(
                                        icon: Icon(
                                          hideConfirmPassword
                                              ? Icons.visibility_off
                                              : Icons.visibility,
                                        ),

                                        onPressed: () {
                                          setState(() {
                                            hideConfirmPassword =
                                                !hideConfirmPassword;
                                          });
                                        },
                                      ),

                                      border: OutlineInputBorder(
                                        borderSide: BorderSide.none,

                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                  ),

                                  SizedBox(height: 25),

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
                                          registerNow();
                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                "Signup Successful",
                                              ),
                                            ),
                                          );
                                        }
                                      },

                                      child: Text(
                                        "Sign up",

                                        style: TextStyle(color: Colors.white),
                                      ),
                                    ),
                                  ),

                                  SizedBox(height: 20),

                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,

                                    children: [
                                      Text("Already have an account?"),

                                      TextButton(
                                        onPressed: () {
                                          Navigator.push(
                                            context,

                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  LoginScreen(),
                                            ),
                                          );
                                        },

                                        child: Text(
                                          "Sign In",

                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,

                                            color: Color.fromARGB(
                                              255,
                                              2,
                                              36,
                                              64,
                                            ),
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
