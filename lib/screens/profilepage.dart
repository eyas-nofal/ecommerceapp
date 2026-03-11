import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerceapp/screens/checkout.dart';
import 'package:ecommerceapp/shared/data_fromfirestore.dart';
import 'package:ecommerceapp/shared/flushbar.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final User? _currentUser = FirebaseAuth.instance.currentUser;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  bool _isLoading = false;

  void _setLoading(bool value) {
    if (mounted) setState(() => _isLoading = value);
  }

  Future<void> _updateUserData(String key, String title) async {
    final controller = TextEditingController();
    
    String? newValue = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: InputDecoration(hintText: "Enter new $key"),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: const Text("Save"),
          ),
        ],
      ),
    );

    if (newValue == null || newValue.isEmpty) return;

    _setLoading(true);
    try {
      await _firestore.collection('users').doc(_currentUser!.uid).update({key: newValue});
      if (mounted) showCustomFlushbar(context, "Success: $title updated!");
    } catch (e) {
      if (mounted) showCustomFlushbar(context, "Error: Could not update data.");
    } finally {
      _setLoading(false);
      controller.dispose();
    }
  }

  Future<void> _handleDeleteAccount() async {
    bool confirm = await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Delete Account"),
        content: const Text("Are you sure? This will permanently delete your profile and data."),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text("Cancel")),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text("Delete", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    ) ?? false;

    if (!confirm) return;

    _setLoading(true);
    try {
      
      await _currentUser!.delete();

      if (mounted) {
        showCustomFlushbar(context, "Account deleted successfully.");
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == 'requires-recent-login') {
        if (mounted) showCustomFlushbar(context, "Please re-login to perform this action.");
      } else {
        if (mounted) showCustomFlushbar(context, "Error: ${e.message}");
      }
    } finally {
      _setLoading(false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_currentUser == null) return const Scaffold(body: Center(child: Text("No User Found")));

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text("Profile"),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                const SizedBox(height: 20),
                _buildHeader(),
                const SizedBox(height: 30),
                _buildInfoCard(),
                const SizedBox(height: 20),
                _buildQuickActions(),
                const SizedBox(height: 40),
                _buildDeleteUserButton(),
                _buildLogoutButton(),
              ],
            ),
          ),
          if (_isLoading)
            Container(
              color: Colors.black26,
              child: const Center(child: CircularProgressIndicator()),
            ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        const CircleAvatar(
          radius: 50,
          backgroundColor: Colors.blueAccent,
          child: Icon(Icons.person, size: 55, color: Colors.white),
        ),
        const SizedBox(height: 12),
        DataFromFirestore(documentId: _currentUser!.uid, isEmail: false),
        DataFromFirestore(documentId: _currentUser.uid, isEmail: true),
      ],
    );
  }

  Widget _buildInfoCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: const Color.fromARGB(14, 0, 0, 0), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        children: [
          _buildProfileTile(
            icon: Icons.person_outline,
            title: "Update Username",
            onTap: () => _updateUserData("username", "Edit Username"),
          ),
        
        ],
      ),
    );
  }

  Widget _buildProfileTile({required IconData icon, required String title, required VoidCallback onTap}) {
    return ListTile(
      leading: Icon(icon, color: Colors.blueAccent),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 14),
      onTap: onTap,
    );
  }

  Widget _buildQuickActions() {
    return Row(
      children: [
        Expanded(
          child: InkWell(
            
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const Checkout())),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: const Column(
                children: [
                  Icon(Icons.shopping_bag_outlined, color: Colors.blueAccent, size: 28),
                  SizedBox(height: 8),
                  Text("My Cart", style: TextStyle(fontWeight: FontWeight.w600)),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLogoutButton() {
    return TextButton.icon(
      style: TextButton.styleFrom(foregroundColor: Colors.blueGrey, padding: const EdgeInsets.all(15)),
      onPressed: () {
        FirebaseAuth.instance.signOut();
        Navigator.pop(context);
      },
      icon: const Icon(Icons.logout),
      label: const Text("Logout", style: TextStyle(fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildDeleteUserButton() {
    return SizedBox(
      width: double.infinity,
      child: TextButton.icon(
        style: TextButton.styleFrom(foregroundColor: Colors.red, padding: const EdgeInsets.all(15)),
        onPressed: _handleDeleteAccount,
        icon: const Icon(Icons.delete_forever),
        label: const Text("Delete Account", style: TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }
}