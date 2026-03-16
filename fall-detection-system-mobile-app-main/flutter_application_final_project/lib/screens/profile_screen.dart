import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../widgets/sidebar.dart';
import '../widgets/top_bar.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final int _selectedMenuIndex = 3;
  bool _notificationsEnabled = true;
  String _fallSensitivity = 'Medium';

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 800;

    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      drawer: isMobile ? Drawer(child: Sidebar(selectedIndex: _selectedMenuIndex, onItemSelected: (index) => _handleNavigation(context, index))) : null,
      body: Row(
        children: [
          if (!isMobile) Sidebar(selectedIndex: _selectedMenuIndex, onItemSelected: (index) => _handleNavigation(context, index)),
          Expanded(
            child: Column(
              children: [
                const TopBar(),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      children: [
                        _buildProfileHeader(),
                        const SizedBox(height: 24),
                        _buildSettingsGrid(context),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 50,
            backgroundColor: Color(0xFFE2E8F0),
            child: Icon(Icons.person, size: 50, color: Colors.grey),
          ),
          const SizedBox(width: 24),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('John Doe', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                const Text('67 Years Old • 123 Penny Lane, Liverpool', style: TextStyle(color: Colors.grey)),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  children: [
                    _buildChip('Hypertension', Colors.blue.shade50, Colors.blue),
                    _buildChip('Arthritis', Colors.blue.shade50, Colors.blue),
                    _buildChip('Blood Type: A+', Colors.red.shade50, Colors.red),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsGrid(BuildContext context) {
    final bool isWide = MediaQuery.of(context).size.width > 1100;
    return isWide 
      ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(child: _buildDeviceStatus()),
          const SizedBox(width: 24),
          Expanded(child: _buildAppSettings()),
        ])
      : Column(children: [
          _buildDeviceStatus(),
          const SizedBox(height: 24),
          _buildAppSettings(),
        ]);
  }

  Widget _buildDeviceStatus() {
    return _buildCard(
      title: 'Device Status',
      icon: Icons.smartphone,
      iconColor: Colors.indigo,
      child: Column(
        children: [
          _buildInfoRow('Device ID', 'GYRO-7723-X'),
          _buildInfoRow('Firmware Version', 'v2.4.1'),
          _buildInfoRow('Last Sync', '10 mins ago'),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.green.shade50, borderRadius: BorderRadius.circular(8)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('Battery Level', style: TextStyle(color: Colors.green, fontWeight: FontWeight.w500)),
                Text('85%', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildAppSettings() {
    return _buildCard(
      title: 'Application Settings',
      icon: Icons.settings_outlined,
      iconColor: Colors.grey,
      child: Column(
        children: [
          SwitchListTile(
            title: const Text('Push Notifications', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
            subtitle: const Text('Receive alerts on your phone', style: TextStyle(fontSize: 12)),
            value: _notificationsEnabled,
            onChanged: (val) => setState(() => _notificationsEnabled = val),
            contentPadding: EdgeInsets.zero,
          ),
          ListTile(
            title: const Text('Fall Sensitivity', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
            subtitle: const Text('Adjust detection threshold', style: TextStyle(fontSize: 12)),
            trailing: DropdownButton<String>(
              value: _fallSensitivity,
              items: ['Low', 'Medium', 'High'].map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
              onChanged: (val) => setState(() => _fallSensitivity = val!),
            ),
            contentPadding: EdgeInsets.zero,
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(foregroundColor: Colors.red, side: const BorderSide(color: Color(0xFFFFEBEE))),
              child: const Text('Sign Out'),
            ),
          )
        ],
      ),
    );
  }

  // --- Helper Widgets ---
  Widget _buildCard({required String title, required IconData icon, required Color iconColor, required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey.shade200)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Icon(icon, color: iconColor, size: 20),
            const SizedBox(width: 8),
            Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ]),
          const Divider(height: 32),
          child,
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text(label, style: const TextStyle(color: Colors.grey)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w500)),
      ]),
    );
  }

  Widget _buildChip(String label, Color bg, Color text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(20)),
      child: Text(label, style: TextStyle(color: text, fontSize: 12, fontWeight: FontWeight.w500)),
    );
  }

  void _handleNavigation(BuildContext context, int index) {
    if (index == _selectedMenuIndex) return;
    if (index == 0) Navigator.of(context).pushReplacementNamed('/');
    if (index == 1) Navigator.of(context).pushReplacementNamed('/history');
    if (index == 2) Navigator.of(context).pushReplacementNamed('/relatives');
  }
}