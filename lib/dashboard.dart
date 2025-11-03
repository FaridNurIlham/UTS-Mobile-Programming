import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  final String userName = 'Farid Nur Ilham';

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).colorScheme.primary;
    final accentColor = Theme.of(context).colorScheme.secondary;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sinabung'),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: primaryColor.withOpacity(0.1),
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Halo, $userName!',
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: primaryColor)),
                const SizedBox(height: 10),
                Center(
                  child: Image.asset('assets/images/logo.png', height: 110),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: GridView.count(
              crossAxisCount: 3,
              padding: const EdgeInsets.all(20),
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              children: [
                _menuItem(
                  context,
                  icon: Icons.person,
                  label: 'Profil',
                  color: primaryColor,
                  onTap: () => Navigator.pushNamed(context, '/profil'),
                ),
                _menuItem(
                  context,
                  icon: Icons.list_alt,
                  label: 'Data',
                  color: accentColor,
                  onTap: () {},
                ),
                _menuItem(
                  context,
                  icon: Icons.settings,
                  label: 'Pengaturan',
                  color: Colors.teal,
                  onTap: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _menuItem(BuildContext context,
      {required IconData icon,
      required String label,
      required Color color,
      required Function() onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.4)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 40),
            const SizedBox(height: 10),
            Text(
              label,
              style: TextStyle(fontSize: 15, color: Colors.grey[800]),
            ),
          ],
        ),
      ),
    );
  }
}
