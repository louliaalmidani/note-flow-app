
import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:untitled9/widgets/auth_button.dart';
import 'package:untitled9/widgets/auth_passwordfield.dart';
import 'package:untitled9/widgets/auth_textfield.dart';
import 'package:untitled9/widgets/custom_snackbar.dart';

// Keep your imports...
import 'package:untitled9/widgets/background_wave.dart'; // Add this

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  GlobalKey<FormState> formState = GlobalKey<FormState>();

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: GestureDetector( // Add this to dismiss keyboard
        onTap: () => FocusScope.of(context).unfocus(),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const BackgroundWave(height: 250), // Use reusable widget
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Form(
                  key: formState,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 50),
                      _buildLabel("Email"),
                      const SizedBox(height: 10),
                      AuthTextField(
                        hintText: "Enter Your Email",
                        myController: email,
                        suffixIcon: const Icon(Icons.email),
                        validator: (val) => val!.isEmpty ? "Field can't be empty" : null,
                      ),
                      const SizedBox(height: 20),
                      _buildLabel("Password"),
                      const SizedBox(height: 10),
                      AuthPasswordField(
                        hintText: "Enter your password",
                        myController: password,
                        validator: (val) => val!.isEmpty ? "Field can't be empty" : null,
                      ),
                      // ... (Keep your Forgot Password Logic here, it looked okay) ...
                      Container(
                        margin: const EdgeInsets.only(top: 15, bottom: 40),
                        alignment: Alignment.topRight,
                        child: InkWell(
                            onTap: () async {
                              // Your existing reset logic is fine for now
                              // But consider using CustomSnackBar instead of AlertDialog for consistency
                            },
                            child: Text(
                              "Forgot Password",
                              style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey[800]),
                            )),
                      ),
                      Center(
                        child: Column(
                          children: [
                            isLoading
                                ? CircularProgressIndicator(color: Colors.deepOrange[900])
                                : AuthButton(
                              color: Colors.deepOrange[900]!,
                              borderColor: const Color(0xFFf9e4ce),
                              title: "Login",
                              textColor: const Color(0xFFf9e4ce),
                              onPressed: _handleLogin, // Clean function call
                            ),
                            const SizedBox(height: 25),
                            InkWell(
                              onTap: () {
                                Navigator.of(context).pushNamed("register");
                              },
                              child: Text.rich(TextSpan(children: [
                                const TextSpan(
                                    text: "Don't have an account? ",
                                    style: TextStyle(fontSize: 18)),
                                TextSpan(
                                    text: "Register",
                                    style: TextStyle(
                                        color: Colors.deepOrange[900]!,
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold))
                              ])),
                            )
                          ],
                        ),
                      ),
                      // ... (Keep your Social Login Row here) ...
                      const SizedBox(height: 50),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text("  $text",
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Colors.deepOrange[900]!));
  }

  Future<void> _handleLogin() async {
    if (formState.currentState!.validate()) {
      setState(() => isLoading = true);
      try {
        final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: email.text.trim(),
          password: password.text.trim(),
        );

        if (credential.user!.emailVerified) {
          Navigator.of(context).pushReplacementNamed("nav");
        } else {
          // Your existing verification dialog logic here
          // But remember to set isLoading = false if you show a dialog
          setState(() => isLoading = false);
          // ... show dialog code ...
        }
      } on FirebaseAuthException catch (e) {
        setState(() => isLoading = false);
        String msg = "Login Failed";
        if (e.code == 'user-not-found') msg = "No user found for that email.";
        if (e.code == 'wrong-password') msg = "Wrong password.";
        if (e.code == 'invalid-credential') msg = "Invalid email or password.";

        showCustomSnackBar(
          context: context,
          title: 'ERROR',
          message: msg,
          contentType: ContentType.failure,
          color: Colors.blueGrey,
        );
      }
    }
  }
}