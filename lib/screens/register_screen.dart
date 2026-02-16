import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:untitled9/widgets/auth_button.dart';
import 'package:untitled9/widgets/auth_passwordfield.dart';
import 'package:untitled9/widgets/auth_textfield.dart';
import 'package:untitled9/widgets/background_wave.dart'; // Import the new widget
import 'package:untitled9/widgets/custom_snackbar.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController name = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController confirmPassword = TextEditingController();
  final GlobalKey<FormState> formState = GlobalKey<FormState>();

  bool isLoading = false; // To show loading spinner

  // Email Validation Regex
  bool isEmailValid(String email) {
    return RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
        .hasMatch(email);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      // Hide keyboard when tapping outside
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const BackgroundWave(height: 250), // Replaced the massive code block
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Form(
                  key: formState,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 40),
                      _buildLabel("Username"),
                      const SizedBox(height: 10),
                      AuthTextField(
                        hintText: "Enter your name",
                        myController: name,
                        suffixIcon: const Icon(Icons.person),
                        validator: (val) => val!.isEmpty ? "Enter your name" : null,
                      ),
                      const SizedBox(height: 15),
                      _buildLabel("Email"),
                      const SizedBox(height: 10),
                      AuthTextField(
                        hintText: "Enter your email",
                        myController: email,
                        suffixIcon: const Icon(Icons.email),
                        validator: (val) {
                          if (val!.isEmpty) return "Email is required";
                          if (!isEmailValid(val)) return "Enter a valid email";
                          return null;
                        },
                      ),
                      const SizedBox(height: 15),
                      _buildLabel("Password"),
                      const SizedBox(height: 10),
                      AuthPasswordField(
                        hintText: "Enter your password",
                        myController: password,
                        validator: (val) {
                          if (val!.isEmpty) return "Password is required";
                          if (val.length < 6) return "Password must be at least 6 chars";
                          return null;
                        },
                      ),
                      const SizedBox(height: 15),
                      _buildLabel("Confirm Password"),
                      const SizedBox(height: 10),
                      AuthPasswordField(
                        hintText: "Confirm Password",
                        myController: confirmPassword,
                        validator: (val) {
                          if (val!.isEmpty) return "Confirm your password";
                          if (val != password.text) return "Passwords do not match";
                          return null;
                        },
                      ),
                      const SizedBox(height: 50),
                      Center(
                        child: Column(
                          children: [
                            isLoading
                                ? CircularProgressIndicator(color: Colors.deepOrange[900])
                                : AuthButton(
                              color: Colors.deepOrange[900]!,
                              borderColor: const Color(0xFFf9e4ce),
                              title: "Register",
                              textColor: const Color(0xFFf9e4ce),
                              onPressed: _handleRegister,
                            ),
                            const SizedBox(height: 15),
                            InkWell(
                              onTap: () => Navigator.of(context).pushNamed("login"),
                              child: Text.rich(TextSpan(children: [
                                const TextSpan(
                                    text: "Have An Account? ",
                                    style: TextStyle(fontSize: 18)),
                                TextSpan(
                                    text: "Login",
                                    style: TextStyle(
                                        color: Colors.deepOrange[900]!,
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold))
                              ])),
                            ),
                            const SizedBox(height: 30), // Bottom padding
                          ],
                        ),
                      )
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

  // Helper widget for labels to keep build method clean
  Widget _buildLabel(String text) {
    return Text("  $text",
        style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Colors.deepOrange[900]!));
  }

  Future<void> _handleRegister() async {
    if (formState.currentState!.validate()) {
      setState(() => isLoading = true); // Start Loading

      try {
        // 1. Create User
        final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: email.text.trim(),
          password: password.text.trim(),
        );

        // 2. IMPORTANT: Update the Display Name (This was missing!)
        if (credential.user != null) {
          await credential.user!.updateDisplayName(name.text.trim());
          await credential.user!.reload(); // Refresh user data
        }

        // 3. Send Verification
        await credential.user!.sendEmailVerification();

        if (mounted) {
          showCustomSnackBar(
            context: context,
            title: "Success",
            message: "Account created! Please verify your email.",
            contentType: ContentType.success,
            color: Colors.green,
          );
          Navigator.of(context).pushReplacementNamed("login");
        }
      } on FirebaseAuthException catch (e) {
        String errorMessage = 'An error occurred';
        if (e.code == 'weak-password') errorMessage = 'The password is too weak.';
        if (e.code == 'email-already-in-use') errorMessage = 'Email already exists.';

        if (mounted) {
          showCustomSnackBar(
            context: context,
            title: 'Registration Failed',
            message: errorMessage,
            contentType: ContentType.failure,
            color: Colors.red,
          );
        }
      } catch (e) {
        print(e);
      } finally {
        if (mounted) setState(() => isLoading = false); // Stop Loading
      }
    }
  }
}