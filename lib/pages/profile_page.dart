import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:untitled9/screens/login_screen.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final User? user = FirebaseAuth.instance.currentUser;
  late TextEditingController _nameController;
  late TextEditingController _emailController;

  bool _isEditing = false;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: user?.displayName ?? "User");
    _emailController = TextEditingController(text: user?.email ?? "");
  }

  // Feature: Update Display Name in Firebase Auth
  Future<void> _updateProfile() async {
    setState(() => _isLoading = true);
    try {
      await user?.updateDisplayName(_nameController.text.trim());
      await user?.reload(); // Refresh local user data

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Profile updated successfully!"),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
        ),
      );

      setState(() => _isEditing = false);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e"), backgroundColor: Colors.red),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  // Feature: Send Password Reset Email
  Future<void> _resetPassword() async {
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: user!.email!);
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text("Check your Email"),
          content: Text("We have sent a password reset link to ${user!.email}"),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: Text("OK"))
          ],
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e"), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Get Initials for Avatar (e.g. "Ali Ahmed" -> "A")
    String initial = _nameController.text.isNotEmpty
        ? _nameController.text[0].toUpperCase()
        : "?";

    // Get "Member Since" date
    String memberSince = user?.metadata.creationTime != null
        ? DateFormat.yMMMd().format(user!.metadata.creationTime!)
        : "Unknown";

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.grey[100],
        title: const Text(
          "My Profile",
          style: TextStyle(
              fontSize: 26, fontWeight: FontWeight.bold, color: Colors.black),
        ),
        actions: [
          // Edit / Save Button logic
          IconButton(
            icon: Icon(
              _isEditing ? Icons.check_circle : Icons.edit,
              color: _isEditing ? Colors.green : Colors.black,
              size: 28,
            ),
            onPressed: () {
              if (_isEditing) {
                _updateProfile();
              } else {
                setState(() => _isEditing = true);
              }
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // 1. THE BIG HEADER CARD
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(30),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.deepOrange[900]!, Colors.deepOrange[400]!],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                      color: Colors.deepOrange.withOpacity(0.3),
                      blurRadius: 15,
                      offset: const Offset(0, 10))
                ],
              ),
              child: Column(
                children: [
                  // The "No Photo" Avatar
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.white,
                    child: Text(
                      initial,
                      style: TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepOrange[900]),
                    ),
                  ),
                  SizedBox(height: 15),
                  Text(
                    _nameController.text,
                    style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                  Text(
                    user?.email ?? "No Email",
                    style: TextStyle(fontSize: 14, color: Colors.white70),
                  ),
                ],
              ),
            ),

            SizedBox(height: 30),

            // 2. INFORMATION FORM
            _buildSectionHeader("Basic Information"),
            SizedBox(height: 15),

            _buildTextField(
              controller: _nameController,
              label: "Display Name",
              icon: Icons.person_outline,
              isEnabled: _isEditing,
            ),
            SizedBox(height: 15),
            _buildTextField(
              controller: _emailController,
              label: "Email Address",
              icon: Icons.email_outlined,
              isEnabled: false, // Email is locked usually
            ),

            SizedBox(height: 30),

            // 3. STATS & SECURITY
            _buildSectionHeader("Account Insights"),
            SizedBox(height: 15),

            // Member Since Card
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.grey[200]!),
              ),
              child: Row(
                children: [
                  Icon(Icons.calendar_month_outlined, color: Colors.deepOrange[900]),
                  SizedBox(width: 15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Member Since", style: TextStyle(color: Colors.grey)),
                      Text(memberSince, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    ],
                  )
                ],
              ),
            ),

            SizedBox(height: 15),

            // Change Password Button
            InkWell(
              onTap: _resetPassword,
              child: Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.grey[200]!),
                ),
                child: Row(
                  children: [
                    Icon(Icons.lock_reset, color: Colors.deepOrange[900]),
                    SizedBox(width: 15),
                    Text("Change Password", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    Spacer(),
                    Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                  ],
                ),
              ),
            ),

            SizedBox(height: 40),

            // 4. SIGN OUT BUTTON
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.red,
                  elevation: 0,
                  side: BorderSide(color: Colors.red[100]!, width: 2),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                onPressed: () async {
                  await FirebaseAuth.instance.signOut();
                  if(mounted) {
                    // Navigate to Login and remove all previous routes
                    Navigator.of(context).pushNamedAndRemoveUntil("login", (route) => false);
                  }
                },
                child: Text("Log Out", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // Helper Widgets for Cleaner Code
  Widget _buildSectionHeader(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
            color: Colors.grey[600],
            fontSize: 12,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required bool isEnabled,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: isEnabled ? Colors.white : Colors.grey[200],
        borderRadius: BorderRadius.circular(15),
        boxShadow: isEnabled
            ? [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 5))]
            : [],
      ),
      child: TextField(
        controller: controller,
        enabled: isEnabled,
        style: TextStyle(color: isEnabled ? Colors.black : Colors.grey[600]),
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: isEnabled ? Colors.deepOrange[900] : Colors.grey),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
          contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        ),
      ),
    );
  }
}