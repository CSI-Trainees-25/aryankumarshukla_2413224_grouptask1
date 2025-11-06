import 'package:flutter/material.dart';
import '../widgets/custom_text_field.dart';

class LoginScreen extends StatefulWidget {
   LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool rememberMe = false;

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
              // Logo
              Image.asset('assets/logo.png', height: 80),

              SizedBox(height: 40),
              Text(
                "Log in to your Account",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
               SizedBox(height: 8),
                 Text(
                "Welcome back, Please enter your details",
                style: TextStyle(color: Colors.grey),
              ),
                 SizedBox(height: 30),

              // Google button
              ElevatedButton.icon(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  side:  BorderSide(color: Colors.grey),
                  minimumSize:  Size(double.infinity, 50),
                ),
                icon: Image.asset('assets/google.png', height: 20),
                label:  Text(
                  'Continue with Google',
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
              // Email & Password
              CustomTextField(
                  hintText: "Email Address", controller: emailController),
               SizedBox(height: 15),
              CustomTextField(
                hintText: "Password",
                isPassword: true,
                controller: passwordController,
              ),

               SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Checkbox(
                        value: rememberMe,
                        onChanged: (val) =>
                            setState(() => rememberMe = val ?? false),
                      ),
                       Text("Remember Me")
                    ],
                  ),
                  TextButton(
                    onPressed: () {},
                    child:  Text("Forgot Password?",
                        style: TextStyle(color: Colors.black)),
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
                child:  Text("Log in",
                    style: TextStyle(color: Colors.white, fontSize: 16)),
              ),

               SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                   Text("Don’t have an account? "),
                  GestureDetector(
                    onTap: () => Navigator.pushNamed(context, '/signup'),
                    child:  Text("Sign Up",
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
