import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('我的'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        children: [
          // 用户信息卡片
          _buildUserCard(context),
          const SizedBox(height: 16),
          
          // 会员状态
          _buildSection(
            context,
            '会员',
            [
              _buildMenuItem(
                icon: Icons.workspace_premium,
                title: '开通会员',
                subtitle: '解锁全部功能',
                onTap: () {},
              ),
            ],
          ),
          const SizedBox(height: 16),
          
          // 设置
          _buildSection(
            context,
            '设置',
            [
              _buildMenuItem(
                icon: Icons.palette,
                title: '外观',
                subtitle: '深色模式',
                onTap: () {},
              ),
              _buildMenuItem(
                icon: Icons.notifications,
                title: '通知',
                onTap: () {},
              ),
              _buildMenuItem(
                icon: Icons.storage,
                title: '存储',
                subtitle: '本地存储',
                onTap: () {},
              ),
            ],
          ),
          const SizedBox(height: 16),
          
          // 关于
          _buildSection(
            context,
            '关于',
            [
              _buildMenuItem(
                icon: Icons.info,
                title: '关于我们',
                onTap: () {},
              ),
              _buildMenuItem(
                icon: Icons.star,
                title: '评价',
                onTap: () {},
              ),
              _buildMenuItem(
                icon: Icons.help,
                title: '帮助',
                onTap: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildUserCard(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.secondary,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 32,
            child: Icon(Icons.person, size: 32),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '游客用户',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '登录解锁更多功能',
                  style: TextStyle(color: Colors.grey[400]),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: () {},
            child: const Text('登录'),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(BuildContext context, String title, List<Widget> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.secondary,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(children: items),
        ),
      ],
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    String? subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      subtitle: subtitle != null ? Text(subtitle) : null,
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
