import 'package:flutter/material.dart';
import '../constants/colors.dart';
import 'profile_screen.dart';
class RideHistoryScreen extends StatelessWidget {
  const RideHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      drawer: _buildSideDrawer(context),
      appBar: AppBar(
        backgroundColor: primaryBlue,
        title: const Text(
          'Ride History',
          style: TextStyle(color: whiteColor),
        ),
        centerTitle: true,
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: whiteColor),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.history, color: greyColor, size: 80),
            SizedBox(height: 16),
            Text(
              'No rides yet!',
              style: TextStyle(
                color: primaryBlue,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Your ride history will appear here',
              style: TextStyle(color: greyColor, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSideDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(top: 50, bottom: 24, left: 24, right: 24),
            decoration: const BoxDecoration(color: primaryBlue),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 70,
                  width: 70,
                  decoration: BoxDecoration(
                    color: accentOrange,
                    borderRadius: BorderRadius.circular(35),
                  ),
                  child: const Icon(Icons.person, color: Colors.white, size: 40),
                ),
                const SizedBox(height: 12),
                const Text(
                  'John Doe',
                  style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const Text(
                  '+92 300 1234567',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.home, color: primaryBlue),
            title: const Text('Home', style: TextStyle(color: primaryBlue)),
            onTap: () {
  Navigator.popUntil(context, (route) => route.isFirst);
},
          ),
          ListTile(
            leading: const Icon(Icons.history, color: accentOrange),
            title: const Text('Ride History', style: TextStyle(color: accentOrange, fontWeight: FontWeight.bold)),
            tileColor: accentOrange.withOpacity(0.1),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: const Icon(Icons.person, color: primaryBlue),
            title: const Text('Profile', style: TextStyle(color: primaryBlue)),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const _ProfileNavigator()),
              );
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.help_outline, color: primaryBlue),
            title: const Text('Help & Support', style: TextStyle(color: primaryBlue)),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: const Icon(Icons.logout, color: primaryBlue),
            title: const Text('Logout', style: TextStyle(color: primaryBlue)),
            onTap: () => Navigator.pop(context),
          ),
          const Spacer(),
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text('SwiftRide v1.0.0', style: TextStyle(color: greyColor, fontSize: 12)),
          ),
        ],
      ),
    );
  }
}

class _ProfileNavigator extends StatelessWidget {
  const _ProfileNavigator();

  @override
  Widget build(BuildContext context) {
    return const ProfileScreen();
  }
}