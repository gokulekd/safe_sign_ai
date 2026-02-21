import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:safe_sign_ai/core/theme/app_colors.dart';
import 'package:safe_sign_ai/presentation/screens/login_screen.dart';
import 'package:safe_sign_ai/presentation/screens/privacy_screen.dart';
import 'package:safe_sign_ai/presentation/screens/subscription_screen.dart';
import 'package:safe_sign_ai/presentation/screens/terms_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final bool _isLoggedIn = true; // Set to true to see profile
  bool _isEditing = false;
  late TextEditingController _nameController;

  // Mock Data
  final String _email = 'gokul@example.com';
  final String _plan = 'free'; // 'pro' or 'free'
  final String _joinDate = 'February 2026';
  final int _totalScans = 12;
  final double _avgRisk = 4.5;
  final int _flagsFound = 34;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: 'Gokul K S');
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _handleSignOut() {
    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: const Text('Sign Out'),
        content: const Text('Are you sure you want to sign out?'),
        actions: [
          CupertinoDialogAction(
            child: const Text('Cancel'),
            onPressed: () => Navigator.pop(context),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                CupertinoPageRoute(builder: (_) => const LoginScreen()),
              );
            },
            child: const Text('Sign Out'),
          ),
        ],
      ),
    );
  }

  String get _initials {
    final parts = _nameController.text.trim().split(' ');
    if (parts.isEmpty || _nameController.text.trim().isEmpty) return '?';
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    if (!_isLoggedIn) {
      return _buildLoggedOutState();
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7), // Background off-white
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _buildHeader()),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 40),
              child: Column(
                children: [
                  _buildStatsSection(),
                  const SizedBox(height: 24),
                  _buildMenuSection(
                    title: 'ACCOUNT',
                    items: [
                      _MenuItemProps(
                        icon: CupertinoIcons.star_fill,
                        iconColor: AppColors.accent,
                        iconBgColor: AppColors.accent.withValues(alpha: 0.15),
                        title: 'Subscription',
                        onTap: () {
                          Navigator.push(
                            context,
                            CupertinoPageRoute(
                              builder: (_) => const SubscriptionScreen(),
                            ),
                          );
                        },
                      ),
                      _MenuItemProps(
                        icon: CupertinoIcons.time_solid,
                        iconColor: const Color(0xFF64748B),
                        iconBgColor: const Color(
                          0xFF64748B,
                        ).withValues(alpha: 0.15),
                        title: 'Scan History',
                        onTap: () {}, // TODO: Scan history
                      ),
                      _MenuItemProps(
                        icon: CupertinoIcons.settings_solid,
                        iconColor: const Color(0xFF6366F1),
                        iconBgColor: const Color(
                          0xFF6366F1,
                        ).withValues(alpha: 0.15),
                        title: 'Settings',
                        onTap: () {}, // TODO: Settings
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  _buildMenuSection(
                    title: 'LEGAL',
                    items: [
                      _MenuItemProps(
                        icon: CupertinoIcons.shield_fill,
                        iconColor: const Color(0xFF10B981), // Success Map
                        iconBgColor: const Color(
                          0xFF10B981,
                        ).withValues(alpha: 0.15),
                        title: 'Privacy Policy',
                        onTap: () {
                          Navigator.push(
                            context,
                            CupertinoPageRoute(
                              builder: (_) => const PrivacyPolicyScreen(),
                            ),
                          );
                        },
                      ),
                      _MenuItemProps(
                        icon: CupertinoIcons.doc_text_fill,
                        iconColor: const Color(0xFFF59E0B), // Warning Map
                        iconBgColor: const Color(
                          0xFFF59E0B,
                        ).withValues(alpha: 0.15),
                        title: 'Terms & Conditions',
                        onTap: () {
                          Navigator.push(
                            context,
                            CupertinoPageRoute(
                              builder: (_) => const TermsAndConditionsScreen(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: InkWell(
                        onTap: _handleSignOut,
                        borderRadius: BorderRadius.circular(16),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Row(
                            children: [
                              Container(
                                width: 36,
                                height: 36,
                                decoration: BoxDecoration(
                                  color: const Color(
                                    0xFFEF4444,
                                  ).withValues(alpha: 0.15),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  CupertinoIcons.square_arrow_right,
                                  color: Color(0xFFEF4444),
                                  size: 18,
                                ),
                              ),
                              const SizedBox(width: 12),
                              const Text(
                                'Sign Out',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFFEF4444), // Danger Map
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  Text(
                    'Member since $_joinDate',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF94A3B8), // Muted Map
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoggedOutState() {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(CupertinoIcons.back, color: Color(0xFF0A1324)),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Profile',
          style: TextStyle(
            color: Color(0xFF0A1324),
            fontWeight: FontWeight.w700,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              CupertinoIcons.person_crop_circle_fill,
              size: 80,
              color: Color(0xFFCBD5E1),
            ),
            const SizedBox(height: 16),
            const Text(
              'Please sign in to view your profile',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Color(0xFF64748B),
              ),
            ),
            const SizedBox(height: 32),
            CupertinoButton(
              color: AppColors.accent,
              onPressed: () {
                Navigator.of(context).pushReplacement(
                  CupertinoPageRoute(builder: (_) => const LoginScreen()),
                );
              },
              child: const Text(
                'Sign In',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF0A1324), // Colors.navy
            Color(0xFF1D2436), // Colors.navyLight
          ],
        ),
      ),
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 16,
        bottom: 32,
        left: 20,
        right: 20,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: const Icon(CupertinoIcons.back, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
              const Text(
                'Profile',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              IconButton(
                icon: Icon(
                  _isEditing
                      ? CupertinoIcons.checkmark_alt
                      : CupertinoIcons.pencil,
                  color: Colors.white,
                ),
                onPressed: () {
                  setState(() {
                    _isEditing = !_isEditing;
                    // Trigger save logic natively via bloc/riverpod in realistic scenario
                  });
                },
              ),
            ],
          ),
          const SizedBox(height: 24),
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.accent.withValues(alpha: 0.2),
            ),
            alignment: Alignment.center,
            child: Text(
              _initials,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w700,
                color: AppColors.accent,
              ),
            ),
          ),
          const SizedBox(height: 12),
          _isEditing
              ? IntrinsicWidth(
                  child: TextField(
                    controller: _nameController,
                    autofocus: true,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                    decoration: const InputDecoration(
                      isDense: true,
                      contentPadding: EdgeInsets.only(bottom: 4),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          color: AppColors.accent,
                          width: 2,
                        ),
                      ),
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          color: AppColors.accent,
                          width: 2,
                        ),
                      ),
                    ),
                    onSubmitted: (_) {
                      setState(() {
                        _isEditing = false;
                      });
                    },
                  ),
                )
              : Text(
                  _nameController.text,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
          const SizedBox(height: 8),
          Text(
            _email,
            style: const TextStyle(fontSize: 14, color: Colors.white70),
          ),
          const SizedBox(height: 16),
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                CupertinoPageRoute(builder: (_) => const SubscriptionScreen()),
              );
            },
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: _plan == 'pro'
                    ? AppColors.accent.withValues(alpha: 0.15)
                    : Colors.white.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    _plan == 'pro'
                        ? CupertinoIcons.star_fill
                        : CupertinoIcons.person_fill,
                    size: 14,
                    color: _plan == 'pro' ? AppColors.accent : Colors.white70,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    _plan == 'pro' ? 'Pro Plan' : 'Free Plan',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: _plan == 'pro' ? AppColors.accent : Colors.white70,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(
                    CupertinoIcons.chevron_forward,
                    size: 14,
                    color: Colors.white70,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsSection() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Row(
        children: [
          Expanded(
            child: _StatCard(
              icon: CupertinoIcons.doc_text_fill,
              iconColor: AppColors.accent,
              value: _totalScans.toString(),
              label: 'Total Scans',
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _StatCard(
              icon: CupertinoIcons.speedometer,
              iconColor: _avgRisk <= 3
                  ? const Color(0xFF10B981)
                  : _avgRisk <= 6
                  ? const Color(0xFFF59E0B)
                  : const Color(0xFFEF4444),
              value: _totalScans > 0 ? _avgRisk.toString() : '-',
              label: 'Avg Risk',
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _StatCard(
              icon: CupertinoIcons.exclamationmark_triangle_fill,
              iconColor: const Color(0xFFEF4444),
              value: _flagsFound.toString(),
              label: 'Flags Found',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuSection({
    required String title,
    required List<_MenuItemProps> items,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 8, bottom: 8),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Color(0xFF94A3B8),
                letterSpacing: 1.0,
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: List.generate(items.length, (index) {
                final item = items[index];
                return Column(
                  children: [
                    InkWell(
                      onTap: item.onTap,
                      borderRadius: BorderRadius.only(
                        topLeft: index == 0
                            ? const Radius.circular(16)
                            : Radius.zero,
                        topRight: index == 0
                            ? const Radius.circular(16)
                            : Radius.zero,
                        bottomLeft: index == items.length - 1
                            ? const Radius.circular(16)
                            : Radius.zero,
                        bottomRight: index == items.length - 1
                            ? const Radius.circular(16)
                            : Radius.zero,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Row(
                          children: [
                            Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: item.iconBgColor,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                item.icon,
                                color: item.iconColor,
                                size: 18,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                item.title,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF1E293B),
                                ),
                              ),
                            ),
                            const Icon(
                              CupertinoIcons.chevron_forward,
                              color: Color(0xFFCBD5E1),
                              size: 18,
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (index < items.length - 1)
                      const Padding(
                        padding: EdgeInsets.only(left: 64.0),
                        child: Divider(
                          height: 1,
                          thickness: 1,
                          color: Color(0xFFF1F5F9), // Very light gray divider
                        ),
                      ),
                  ],
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String value;
  final String label;

  const _StatCard({
    required this.icon,
    required this.iconColor,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            offset: const Offset(0, 1),
            blurRadius: 4,
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, color: iconColor, size: 22),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label.toUpperCase(),
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: Color(0xFF64748B),
              letterSpacing: 0.5,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _MenuItemProps {
  final IconData icon;
  final Color iconColor;
  final Color iconBgColor;
  final String title;
  final VoidCallback onTap;

  _MenuItemProps({
    required this.icon,
    required this.iconColor,
    required this.iconBgColor,
    required this.title,
    required this.onTap,
  });
}
