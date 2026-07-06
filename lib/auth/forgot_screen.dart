import 'package:flutter/material.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();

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

                    color: Color.fromARGB(255, 2, 2, 33),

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
                            "Forgot Password",

                            style: TextStyle(
                              color: Colors.white,

                              fontSize: 27,

                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          Text(
                            "Enter your email to reset password",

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

                            SizedBox(height: 30),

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
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text("Reset link sent"),
                                      ),
                                    );
                                  }
                                },

                                child: Text(
                                  "Continue",

                                  style: TextStyle(color: Colors.white),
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
          ),
        ),
      ),
    );
  }
}
