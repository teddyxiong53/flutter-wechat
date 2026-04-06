import 'package:flutter/material.dart';

class DiscoverPage extends StatelessWidget {
  const DiscoverPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('发现'),
        centerTitle: true,
        backgroundColor: const Color(0xFF07C160),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        children: [
          _buildSection([
            _buildItem(icon: Icons.photo_camera, title: '朋友圈', onTap: () {}),
          ]),
          _buildSection([
            _buildItem(icon: Icons.qr_code_scanner, title: '扫一扫', onTap: () {}),
          ]),
          _buildSection([
            _buildItem(icon: Icons.location_on, title: '附近的人', onTap: () {}),
          ]),
          _buildSection([
            _buildItem(icon: Icons.shopping_bag, title: '购物', onTap: () {}),
            _buildItem(icon: Icons.gamepad, title: '游戏', onTap: () {}),
          ]),
        ],
      ),
    );
  }

  Widget _buildSection(List<Widget> children) {
    return Container(
      margin: const EdgeInsets.only(top: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: Colors.grey[300]!),
          bottom: BorderSide(color: Colors.grey[300]!),
        ),
      ),
      child: Column(children: children),
    );
  }

  Widget _buildItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: const Color(0xFF07C160),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Icon(icon, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(child: Text(title, style: const TextStyle(fontSize: 16))),
            Icon(Icons.chevron_right, color: Colors.grey[400]),
          ],
        ),
      ),
    );
  }
}
