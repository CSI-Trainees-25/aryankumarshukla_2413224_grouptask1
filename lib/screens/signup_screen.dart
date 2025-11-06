import 'package:flutter/material.dart';
import '../widgets/custom_text_field.dart';

class SignUpScreen extends StatefulWidget {
   SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  bool agreeToTerms = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding:  EdgeInsets.symmetric(horizontal: 30, vertical: 40),
          child: Column(
            children: [
               SizedBox(height: 30),
              Image.asset('assets/logo.png', height: 80),

               SizedBox(height: 40),
               Text(
                "Create an Account",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
               Text(
                "Sign up now to get started with an account",
                style: TextStyle(color: Colors.grey),
              ),
               SizedBox(height: 30),

              ElevatedButton.icon(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  side:  BorderSide(color: Colors.grey),
                  minimumSize:  Size(double.infinity, 50),
                ),
                icon: Image.asset('assets/google.png', height: 20),
                label:  Text(
                  'Sign up with Google',
                  style: TextStyle(color: Colors.black),
                ),
              ),

               SizedBox(height: 20),
              Row(
                children:  [
                  Expanded(child: Divider(thickness: 1)),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Text("OR"),
                  ),
                  Expanded(child: Divider(thickness: 1)),
                ],
              ),

               SizedBox(height: 20),
              CustomTextField(
                  hintText: "Full Name", controller: nameController),
               SizedBox(height: 15),
              CustomTextField(
                  hintText: "Email Address", controller: emailController),
               SizedBox(height: 15),
              CustomTextField(
                  hintText: "Password",
                  isPassword: true,
                  controller: passwordController),
               SizedBox(height: 15),
              CustomTextField(
                  hintText: "Confirm Password",
                  isPassword: true,
                  controller: confirmPasswordController),

               SizedBox(height: 10),
              Row(
                children: [
                  Checkbox(
                    value: agreeToTerms,
                    onChanged: (val) =>
                        setState(() => agreeToTerms = val ?? false),
                  ),
                   Expanded(
                    child: Text(
                        "I have read and agree to the Term of Service"),
                  )
                ],
              ),

               SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                    backgroundColor:  Color(0xFF0D1B2A),
                    minimumSize:  Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6))),
                child:  Text("Get Started",
                    style: TextStyle(color: Colors.white, fontSize: 16)),
              ),

               SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                   Text("Already have an account? "),
                  GestureDetector(
                    onTap: () => Navigator.pushNamed(context, '/login'),
                    child:  Text("Log in",
                        style: TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.w600)),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
