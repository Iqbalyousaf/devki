import 'package:flutter/material.dart';
import 'package:flutter_application_1/ad_hoc_screen.dart';
import 'login.dart';
import 'package:flutter_application_1/my_add_hoc_events.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  String selectedRole = 'Ops Manager';

  @override
  Widget build(BuildContext context) {
    final isWeb = MediaQuery.of(context).size.width > 600;

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 2,
        titleSpacing: 16,
        title: Text(
          "DAVKI",
          style: TextStyle(
            fontSize: isWeb ? 50 : 40,
            fontStyle: FontStyle.italic,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            color: Colors.black,
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => LoginScreen()),
              );
            },
          )
        ],
      ),

      body: Column(
        children: [
          // Role Buttons like WhatsApp Tabs
          Padding(
            padding: const EdgeInsets.only(top: 16, bottom: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _roleTab('Ops Manager'),
                const SizedBox(width: 10),
                _roleTab('Concierge'),
              ],
            ),
          ),

          const Divider(thickness: 1),

          // Dashboard Content - Centered
          Expanded(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: isWeb
                    ? ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 400),
                  child: _buildRoleSection(),
                )
                    : _buildRoleSection(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Role tab (like WhatsApp tabs)
  Widget _roleTab(String role) {
    final isSelected = selectedRole == role;

    return TextButton(
      onPressed: () => setState(() => selectedRole = role),
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        backgroundColor: isSelected ? Colors.blue[100] : Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
      child: Text(
        role,
        style: TextStyle(
          color: isSelected ? Colors.blue[800] : Colors.black,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  /// Role section render
  Widget _buildRoleSection() {
    return selectedRole == 'Ops Manager'
        ? _buildOpsManagerSection()
        : _buildConciergeSection();
  }

  /// Ops Manager Buttons
  Widget _buildOpsManagerSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildMenuButton('New Ad Hoc', () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const CreateAdHocScreen()),
          );
        }),
        const SizedBox(height: 16),
        _buildMenuButton('HOTO', () {}),
        const SizedBox(height: 16),
        _buildMenuButton('Shift Report', () {}),
      ],
    );
  }

  /// Concierge Buttons
  Widget _buildConciergeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildMenuButton('My Ad Hocs', () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AdHocEventsScreen()),
          );
        }),

        const SizedBox(height: 16),
        _buildMenuButton('HOTO', () {}),
      ],
    );
  }

  /// Reusable Menu Button
  Widget _buildMenuButton(String title, VoidCallback onPressed) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 20),
        side: BorderSide(color: Colors.grey[400]!),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
      child: Text(title, style: const TextStyle(fontSize: 16, color: Colors.black87)),
    );
  }
}
