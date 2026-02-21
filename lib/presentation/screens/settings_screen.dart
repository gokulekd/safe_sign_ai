import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:safe_sign_ai/core/theme/app_colors.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // Mock Data
  final List<dynamic> _scans = [];
  final Map<String, dynamic> _user = {'name': 'John Doe', 'plan': 'free'};

  // Colors mapping from React Native
  final Color _text = const Color(0xFF1E1E1E);
  final Color _textSecondary = const Color(0xFF64748B);
  final Color _textLight = const Color(0xFF94A3B8);
  final Color _border = const Color(0xFFE2E8F0);
  final Color _card = Colors.white;
  final Color _danger = const Color(0xFFEF4444);
  final Color _dangerDim = const Color(0xFFFEF2F2);
  final Color _orange = const Color(0xFFFF8C00); // AppColors.accent
  final Color _orangeDim = const Color(0xFFFFF7ED);
  final Color _success = const Color(0xFF10B981);
  final Color _successDim = const Color(0xFFECFDF5);
  final Color _warning = const Color(0xFFF59E0B);
  final Color _warningDim = const Color(0xFFFFFBEB);
  final Color _indigo = const Color(0xFF6366F1);
  final Color _indigoDim = const Color(0xFFEEF2FF);
  final Color _navyMedium = const Color(0xFF1D2436);
  final Color _navyMediumDim = const Color(0xFFF1F5F9);

  void _handleDeleteAll() {
    HapticFeedback.heavyImpact();
    showDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: const Text('Delete All Data'),
        content: const Text(
          'This will permanently remove all your scan history. This action cannot be undone.',
        ),
        actions: [
          CupertinoDialogAction(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () {
              setState(() {
                _scans.clear();
              });
              HapticFeedback.vibrate();
              Navigator.pop(context);
            },
            child: const Text('Delete All'),
          ),
        ],
      ),
    );
  }

  void _handleSignOut() {
    HapticFeedback.heavyImpact();
    showDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: const Text('Sign Out'),
        content: const Text('Are you sure you want to sign out?'),
        actions: [
          CupertinoDialogAction(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () {
              Navigator.pop(context);
              // Handle sign out routing
            },
            child: const Text('Sign Out'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 20,
                ),
                children: [
                  _buildSection(
                    title: 'DATA & PRIVACY',
                    children: [
                      _buildSettingItem(
                        icon: CupertinoIcons.doc_text,
                        iconColor: _navyMedium,
                        iconBgColor: _navyMediumDim,
                        title: 'Saved Scans',
                        subtitle:
                            "\${_scans.length} contract\${_scans.length != 1 ? 's' : ''} in history",
                      ),
                      _buildDivider(),
                      _buildSettingItem(
                        icon: CupertinoIcons.trash,
                        iconColor: _danger,
                        iconBgColor: _dangerDim,
                        title: 'Delete All Data',
                        titleColor: _scans.isNotEmpty ? _danger : _textLight,
                        subtitle: 'Remove all scan history',
                        onTap: _scans.isNotEmpty ? _handleDeleteAll : null,
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  _buildSection(
                    title: 'ABOUT',
                    children: [
                      _buildSettingItem(
                        icon: CupertinoIcons.shield_lefthalf_fill,
                        iconColor: _orange,
                        iconBgColor: _orangeDim,
                        title: 'SafeSign AI',
                        subtitle: 'Version 1.0.0',
                      ),
                      _buildDivider(),
                      _buildSettingItem(
                        icon: CupertinoIcons.lock_fill,
                        iconColor: _success,
                        iconBgColor: _successDim,
                        title: 'Privacy',
                        subtitle:
                            'Contract text is processed but never permanently stored on servers',
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  _buildSection(
                    title: 'ACCOUNT',
                    children: [
                      _buildSettingItem(
                        icon: CupertinoIcons.person_fill,
                        iconColor: _orange,
                        iconBgColor: _orangeDim,
                        title: 'Profile',
                        subtitle: _user['name'] ?? 'Not signed in',
                        showArrow: true,
                        onTap: () {
                          HapticFeedback.lightImpact();
                          // Navigate to Profile
                        },
                      ),
                      _buildDivider(),
                      _buildSettingItem(
                        icon: CupertinoIcons.suit_diamond_fill,
                        iconColor: _indigo,
                        iconBgColor: _indigoDim,
                        title: 'Subscription',
                        subtitle: _user['plan'] == 'pro'
                            ? 'Pro Plan'
                            : 'Free Plan',
                        showArrow: true,
                        onTap: () {
                          HapticFeedback.lightImpact();
                          // Navigate to Subscription
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  _buildSection(
                    title: 'LEGAL',
                    children: [
                      _buildSettingItem(
                        icon: CupertinoIcons.shield_fill,
                        iconColor: _success,
                        iconBgColor: _successDim,
                        title: 'Privacy Policy',
                        showArrow: true,
                        onTap: () {
                          HapticFeedback.lightImpact();
                          // Navigate to Privacy
                        },
                      ),
                      _buildDivider(),
                      _buildSettingItem(
                        icon: CupertinoIcons.doc_fill,
                        iconColor: _warning,
                        iconBgColor: _warningDim,
                        title: 'Terms & Conditions',
                        showArrow: true,
                        onTap: () {
                          HapticFeedback.lightImpact();
                          // Navigate to Terms
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  _buildSection(
                    title: '',
                    children: [
                      _buildSettingItem(
                        icon: CupertinoIcons.square_arrow_right,
                        iconColor: _danger,
                        iconBgColor: _dangerDim,
                        title: 'Sign Out',
                        titleColor: _danger,
                        onTap: _handleSignOut,
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: _card,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          CupertinoIcons.info_circle,
                          size: 20,
                          color: _textLight,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'SafeSign AI provides information, not legal advice. Always consult a qualified attorney for important legal decisions.',
                            style: TextStyle(
                              fontSize: 13,
                              color: _textSecondary,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: Icon(CupertinoIcons.arrow_left, size: 24, color: _text),
            onPressed: () => Navigator.pop(context),
          ),
          Text(
            'Settings',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: _text,
            ),
          ),
          const SizedBox(width: 48), // To balance the back arrow
        ],
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 8),
            child: Text(
              title,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: _textLight,
                letterSpacing: 1,
              ),
            ),
          ),
        Container(
          decoration: BoxDecoration(
            color: _card,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(children: children),
        ),
      ],
    );
  }

  Widget _buildDivider() {
    return Container(
      height: 1,
      color: _border,
      margin: const EdgeInsets.only(left: 64),
    );
  }

  Widget _buildSettingItem({
    required IconData icon,
    required Color iconColor,
    required Color iconBgColor,
    required String title,
    Color? titleColor,
    String? subtitle,
    bool showArrow = false,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: iconBgColor,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 18, color: iconColor),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: titleColor ?? _text,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(fontSize: 13, color: _textSecondary),
                    ),
                  ],
                ],
              ),
            ),
            if (showArrow)
              Icon(CupertinoIcons.chevron_forward, size: 18, color: _textLight),
          ],
        ),
      ),
    );
  }
}
