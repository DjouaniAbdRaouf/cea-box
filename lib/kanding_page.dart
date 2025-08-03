import 'package:ceabox/core/device_responsive.dart';
import 'package:flutter/material.dart';

class TopAppBar extends StatelessWidget {
  final Function(String section) onMenuTap;

  const TopAppBar({super.key, required this.onMenuTap});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);

    return Container(
      height: 80,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          Image.asset('images/logo-cea-box.png', height: 40),
          const Spacer(),
          if (!isMobile) ...[
            _MenuItem(label: "Home", onTap: () => onMenuTap("start")),
            _MenuItem(label: "Coordination", onTap: () => onMenuTap("services")),
            _MenuItem(label: "Processus Fast-Track", onTap: () => onMenuTap("portfolio")),
            _MenuItem(label: "À propos", onTap: () => onMenuTap("why")),
            _MenuItem(label: "Contact", onTap: () => onMenuTap("contact")),
          ] else ...[
            Builder(
              builder: (context) => IconButton(
                icon: const Icon(Icons.menu, color: Colors.white),
                onPressed: () => Scaffold.of(context).openEndDrawer(),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _MenuItem({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: InkWell(
        onTap: onTap,
        child: Text(label, style: const TextStyle(color: Colors.white, fontSize: 16)),
      ),
    );
  }
}

class TopAppBarDrawer extends StatelessWidget {
  final Function(String section) onMenuTap;

  const TopAppBarDrawer({super.key, required this.onMenuTap});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.black,
      child: ListView(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        children: [
          DrawerHeader(child: Image.asset('images/logo-cea-box.png')),
          _DrawerItem(label: "Home", onTap: () => _onItemTap(context, "start")),
          _DrawerItem(label: "Coordination", onTap: () => _onItemTap(context, "services")),
          _DrawerItem(label: "Processus Fast-Track", onTap: () => _onItemTap(context, "portfolio")),
          _DrawerItem(label: "À propos", onTap: () => _onItemTap(context, "why")),
          _DrawerItem(label: "Contact", onTap: () => _onItemTap(context, "contact")),
        ],
      ),
    );
  }

  void _onItemTap(BuildContext context, String section) {
    Navigator.of(context).maybePop(); // Close the drawer
    onMenuTap(section);
  }
}

class _DrawerItem extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _DrawerItem({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(label, style: const TextStyle(color: Colors.white, fontSize: 18)),
      onTap: onTap,
    );
  }
}
