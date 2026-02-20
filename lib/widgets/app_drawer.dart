import 'package:flutter/material.dart';
import '../screens/about_screen.dart';
import '../screens/department_screen.dart';
import '../screens/doctor_screen.dart';
import '../screens/appointment_screen.dart';
import '../screens/login_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/appointment_history_screen.dart';
import '../services/auth_service.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Drawer(
      width: 280,
      backgroundColor: isDark ? Colors.grey[900] : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(right: Radius.circular(20)),
      ),
      child: Column(
        children: [
          // Header Section
          Container(
            height: 230,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Colors.blue.shade800, Colors.blue.shade600],
              ),
              borderRadius: const BorderRadius.only(
                bottomRight: Radius.circular(20),
              ),
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Logo and Close Button Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.medical_services,
                            color: Colors.white,
                            size: 30,
                          ),
                        ),
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.close, color: Colors.white),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // Hospital Info
                    const Text(
                      "City Medical Center",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Expanded(
                      child: Text(
                        "Quality Healthcare Since 1995",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 12,
                        ),
                      ),
                    ),

                    const SizedBox(height: 5),

                    // User Status
                    if (AuthService.isLoggedIn)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Expanded(
                              child: Icon(
                                Icons.verified,
                                color: Colors.white.withOpacity(0.9),
                                size: 14,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                "Logged In",
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.9),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),

          // Menu Items
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Main Menu Section
                    _buildSectionTitle("MAIN MENU"),
                    const SizedBox(height: 8),

                    _buildMenuItem(
                      context: context,
                      icon: Icons.info_outline,
                      title: "About Us",
                      color: Colors.blue,
                      onTap: () => _navigateTo(context, const AboutScreen()),
                    ),

                    _buildMenuItem(
                      context: context,
                      icon: Icons.business,
                      title: "Departments",
                      color: Colors.green,
                      onTap: () => _navigateTo(context, DepartmentScreen()),
                    ),

                    _buildMenuItem(
                      context: context,
                      icon: Icons.people,
                      title: "Doctors",
                      color: Colors.purple,
                      onTap: () => _navigateTo(context, const DoctorScreen()),
                    ),

                    _buildMenuItem(
                      context: context,
                      icon: Icons.calendar_today,
                      title: "Book Appointment",
                      color: Colors.orange,
                      onTap: () =>
                          _navigateTo(context, const AppointmentScreen()),
                    ),

                    const SizedBox(height: 24),

                    // User Section (Conditional)
                    if (AuthService.isLoggedIn) ...[
                      _buildSectionTitle("MY ACCOUNT"),
                      const SizedBox(height: 8),

                      _buildMenuItem(
                        context: context,
                        icon: Icons.person,
                        title: "My Profile",
                        color: Colors.blue.shade700,
                        onTap: () =>
                            _navigateTo(context, const ProfileScreen()),
                      ),

                      _buildMenuItem(
                        context: context,
                        icon: Icons.history,
                        title: "Appointment History",
                        color: Colors.teal,
                        onTap: () => _navigateTo(
                          context,
                          const AppointmentHistoryScreen(),
                        ),
                      ),

                      const SizedBox(height: 24),
                    ],

                    // Auth Section
                    _buildSectionTitle("ACCOUNT"),
                    const SizedBox(height: 8),

                    if (!AuthService.isLoggedIn)
                      _buildMenuItem(
                        context: context,
                        icon: Icons.login,
                        title: "Login / Register",
                        color: Colors.green.shade600,
                        onTap: () => _navigateTo(context, LoginScreen()),
                      ),

                    if (AuthService.isLoggedIn)
                      _buildMenuItem(
                        context: context,
                        icon: Icons.logout,
                        title: "Logout",
                        color: Colors.red,
                        onTap: () {
                          AuthService.logout();
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: const Text(
                                "Logged out successfully",
                                style: TextStyle(color: Colors.white),
                              ),
                              backgroundColor: Colors.green.shade600,
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          );
                        },
                      ),

                    const SizedBox(height: 30),

                    // Divider
                    Divider(color: Colors.grey.withOpacity(0.3), height: 1),

                    const SizedBox(height: 24),

                    // Quick Actions
                    _buildSectionTitle("QUICK ACTIONS"),
                    const SizedBox(height: 8),

                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        _buildQuickActionChip(
                          icon: Icons.call,
                          label: "Emergency",
                          color: Colors.red,
                          onTap: () {
                            Navigator.pop(context);
                            // Add emergency call functionality
                          },
                        ),
                        _buildQuickActionChip(
                          icon: Icons.location_on,
                          label: "Location",
                          color: Colors.blue,
                          onTap: () {
                            Navigator.pop(context);
                            // Add location functionality
                          },
                        ),
                        _buildQuickActionChip(
                          icon: Icons.share,
                          label: "Share App",
                          color: Colors.green,
                          onTap: () {
                            Navigator.pop(context);
                            // Add share functionality
                          },
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),

                    // App Info
                    Center(
                      child: Column(
                        children: [
                          Text(
                            "Version 1.0.0",
                            style: TextStyle(
                              color: Colors.grey.shade500,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "© 2024 City Medical Center",
                            style: TextStyle(
                              color: Colors.grey.shade500,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 1,
        color: Colors.grey,
      ),
    );
  }

  Widget _buildMenuItem({
    required BuildContext context,
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        onTap: onTap,
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color, size: 22),
        ),
        title: Text(
          title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        trailing: Icon(Icons.chevron_right, color: Colors.grey.shade400),
        contentPadding: const EdgeInsets.symmetric(horizontal: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  Widget _buildQuickActionChip({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withOpacity(0.3), width: 1),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 16),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _navigateTo(BuildContext context, Widget screen) {
    Navigator.pop(context); // Close drawer first
    Future.delayed(const Duration(milliseconds: 200), () {
      Navigator.push(
        context,
        PageRouteBuilder(
          pageBuilder: (_, __, ___) => screen,
          transitionsBuilder: (_, animation, __, child) {
            return SlideTransition(
              position:
                  Tween<Offset>(
                    begin: const Offset(1.0, 0.0),
                    end: Offset.zero,
                  ).animate(
                    CurvedAnimation(parent: animation, curve: Curves.easeInOut),
                  ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      );
    });
  }
}
