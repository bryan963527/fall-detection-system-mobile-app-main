import 'package:flutter/material.dart';
import '../constants/app_colors.dart'; 
import '../widgets/sidebar.dart';
import '../widgets/top_bar.dart';

class RelativesScreen extends StatefulWidget {
  const RelativesScreen({super.key});

  @override
  State<RelativesScreen> createState() => _RelativesScreenState();
}

class _RelativesScreenState extends State<RelativesScreen> {

  final int _selectedMenuIndex = 2; 

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 800;

    return Scaffold(
      
      backgroundColor: AppColors.lightBackground, 
      drawer: isMobile
          ? Drawer(
              child: Sidebar(
                selectedIndex: _selectedMenuIndex,
                onItemSelected: (index) => _handleNavigation(context, index),
              ),
            )
          : null,
      body: Row(
        children: [
          if (!isMobile)
            Sidebar(
              selectedIndex: _selectedMenuIndex,
              onItemSelected: (index) => _handleNavigation(context, index),
            ),
          Expanded(
            child: Column(
              children: [
                const TopBar(),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Emergency Contacts',
                              style: TextStyle(
                                fontSize: 24, 
                                fontWeight: FontWeight.bold,
                                
                              ),
                            ),
                            ElevatedButton.icon(
                              onPressed: () {},
                              icon: const Icon(Icons.add),
                              label: const Text("Add Contact"),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF2563EB), 
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                              ),
                            ),
                          ],
                        ),
                        const Text('Manage who gets notified in case of an emergency.',
                            style: TextStyle(color: Colors.grey)),
                        const SizedBox(height: 24),
                        
                        Wrap(
                          spacing: 16,
                          runSpacing: 16,
                          children: const [
                            ContactCard(name: "Sarah Johnson", relation: "Daughter", phone: "+1 (555) 123-4567", isActive: true),
                            ContactCard(name: "Michael Smith", relation: "Son", phone: "+1 (555) 987-6543", isActive: true),
                            ContactCard(name: "Dr. Emily White", relation: "Doctor", phone: "+1 (555) 555-5555", isActive: false),
                          ],
                        ),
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

  void _handleNavigation(BuildContext context, int index) {
    if (index == _selectedMenuIndex) return;
    if (index == 0) Navigator.of(context).pushReplacementNamed('/'); 
    
  }
}

class ContactCard extends StatefulWidget {
  final String name, relation, phone;
  final bool isActive;

  const ContactCard({
    super.key,
    required this.name,
    required this.relation,
    required this.phone,
    required this.isActive,
  });

  @override
  State<ContactCard> createState() => _ContactCardState();
}

class _ContactCardState extends State<ContactCard> {
  // We initialize the local state with the value passed from the parent
  late bool _isToggled;

  @override
  void initState() {
    super.initState();
    _isToggled = widget.isActive;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300, // Adjusted to match your screenshot layout
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: Colors.blue.shade50,
                child: const Icon(Icons.person, color: Colors.blue, size: 20),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text(widget.relation, 
                      style: const TextStyle(color: Colors.blue, fontSize: 12)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Icon(Icons.phone_outlined, size: 14, color: Colors.grey),
              const SizedBox(width: 8),
              Text(widget.phone, style: const TextStyle(fontSize: 13)),
            ],
          ),
          const Divider(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Emergency Notifications", 
                  style: TextStyle(fontSize: 11, color: Colors.grey)),
              Transform.scale(
                scale: 0.8, // Makes the switch look more like your Figma
                child: Switch(
                  value: _isToggled,
                  activeColor: Colors.green,
                  onChanged: (bool newValue) {
                    setState(() {
                      _isToggled = newValue; // This makes it click on and off
                    });
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}