//login_page.dart
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'signup_page.dart';
import 'forget_password_page.dart';
import 'main_page.dart';

/// LoginPage with email and password fields, "Remember Me", and other login options.
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  LoginPageState createState() => LoginPageState();
}

class LoginPageState extends State<LoginPage> {
  // Firebase Authentication instance.
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Controllers for email and password.
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // Track password visibility.
  bool _obscurePassword = true;
  // Track "Remember Me" checkbox (optional).
  bool _rememberMe = false;

  /// Logs the user in using FirebaseAuth.
  Future<void> login() async {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      showError('Please fill in both email and password.');
      return;
    }
    try {
      final UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      final User? user = userCredential.user;
      if (user != null && !user.emailVerified) {
        showError("Email not verified. Please verify your email before logging in.");
        // Sign out unverified user.
        await _auth.signOut();
        return;
      }

      // On successful login, navigate to MainPage.
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const MainPage()),
        );
      }
    } on FirebaseAuthException catch (e) {
      showError(e.message ?? 'An error occurred');
    }
  }

  /// Displays an error message using a SnackBar.
  void showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(color: Colors.white)),
        backgroundColor: Colors.red,
      ),
    );
  }

  /// Placeholder method for Google Sign-In.
  void loginWithGoogle() {
    // TODO: Implement real Google Sign-In.
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Google Sign-In coming soon!"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Welcome Back!'),
        backgroundColor: Colors.green,
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Email input field.
              const Text(
                "Email",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  hintText: "example@gmail.com",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              // Password input field.
              const Text(
                "Password",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: passwordController,
                obscureText: _obscurePassword,
                decoration: InputDecoration(
                  hintText: "Enter your password",
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    icon: Icon(_obscurePassword ? Icons.visibility : Icons.visibility_off),
                    onPressed: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                  ),
                ),
              ),
              const SizedBox(height: 8),
              // "Remember Me" checkbox and "Forgot Password?" link.
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Checkbox(
                        value: _rememberMe,
                        onChanged: (val) {
                          setState(() {
                            _rememberMe = val ?? false;
                          });
                        },
                      ),
                      const Text("Remember Me"),
                    ],
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const ForgotPasswordPage()),
                      );
                    },
                    child: const Text(
                      "Forgot Password?",
                      style: TextStyle(color: Colors.blue),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Login button.
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: login,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  child: const Text("Login"),
                ),
              ),
              const SizedBox(height: 16),
              // Divider text.
              Center(
                child: Text("Or", style: TextStyle(color: Colors.grey[600])),
              ),
              const SizedBox(height: 8),
              // Google Sign-In button (placeholder).
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: loginWithGoogle,
                  icon: const Icon(Icons.g_mobiledata),
                  label: const Text("Login with Google"),
                ),
              ),
              const SizedBox(height: 16),
              // Navigation to Sign-Up page.
              Center(
                child: TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const SignUpPage()),
                    );
                  },
                  child: const Text(
                    "Don't have an account? Sign Up",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

