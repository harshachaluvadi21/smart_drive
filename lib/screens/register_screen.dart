import 'dart:ui'; // REQUIRED for glass effect
import 'package:flutter/material.dart';
import '../database/auth_service.dart';
import '../database/contact_service.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController userCtrl = TextEditingController();
  final TextEditingController passCtrl = TextEditingController();
  final TextEditingController contactsCtrl = TextEditingController();

  void _register() async {
    final username = userCtrl.text.trim();
    final password = passCtrl.text.trim();

    if (username.length < 3) {
      _showMsg("Username must be at least 3 characters");
      return;
    }

    if (password.length < 6) {
      _showMsg("Password must be at least 6 characters");
      return;
    }

    final contacts = contactsCtrl.text
        .split('\n')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    if (contacts.isEmpty) {
      _showMsg("At least one emergency contact required");
      return;
    }

    if (contacts.length > 5) {
      _showMsg("Maximum 5 emergency contacts allowed");
      return;
    }

    for (final c in contacts) {
      if (!RegExp(r'^\+?[0-9]{10,13}$').hasMatch(c)) {
        _showMsg("Invalid phone number: $c");
        return;
      }
    }

    final userId = await AuthService.register(username, password);
    await ContactService.saveContacts(userId, contacts);

    if (!mounted) return; // Check mounted before using context

    _showMsg("Registration successful");
    Navigator.pop(context);
  }

  void _showMsg(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  // 🔹 Glass card widget
  Widget glassCard({required Widget child}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
          ),
          child: child,
        ),
      ),
    );
  }

  InputDecoration glassInput(String label, {String? hint, IconData? icon}) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      prefixIcon: icon != null ? Icon(icon) : null,
      filled: true,
      fillColor: Colors.white.withValues(alpha: 0.08),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Colors.deepPurpleAccent),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF2C3E50), Color(0xFF4CA1AF)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: glassCard(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.person_add_alt_1,
                      size: 60,
                      color: Colors.white,
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "Register",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),

                    TextField(
                      controller: userCtrl,
                      decoration: glassInput("Username", icon: Icons.person),
                    ),

                    const SizedBox(height: 14),

                    TextField(
                      controller: passCtrl,
                      obscureText: true,
                      decoration: glassInput(
                        "Password",
                        hint: "Minimum 6 characters",
                        icon: Icons.lock,
                      ),
                    ),

                    const SizedBox(height: 14),

                    TextField(
                      controller: contactsCtrl,
                      maxLines: 5,
                      keyboardType: TextInputType.phone,
                      decoration: glassInput(
                        "Emergency Contacts",
                        hint: "One number per line (max 5)",
                        icon: Icons.phone,
                      ),
                    ),

                    const SizedBox(height: 12),

                    const SizedBox(height: 20),

                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: _register,
                        child: const Text("REGISTER"),
                      ),
                    ),

                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text("Already have an account? Login"),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
