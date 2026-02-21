import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:safe_sign_ai/core/theme/app_colors.dart';
import 'package:safe_sign_ai/presentation/screens/history_screen.dart';
import 'package:safe_sign_ai/presentation/screens/profile_screen.dart';
import 'package:safe_sign_ai/presentation/screens/scan_screen.dart';
import 'package:safe_sign_ai/presentation/screens/settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Mock Data mimicking the React Native scan context
  final bool _isLoading = false;
  final List<Map<String, dynamic>> _scans = [
    // Empty for now to show the empty state, or add items to show recent scans
  ];

  double get _avgRisk {
    if (_scans.isEmpty) return 0;
    final total = _scans.fold<double>(
      0,
      (sum, scan) => sum + (scan['risk_score'] as num),
    );
    return (total / _scans.length * 10).roundToDouble() / 10;
  }

  int get _totalFlags {
    return _scans.fold<int>(
      0,
      (sum, scan) => sum + (scan['red_flags'] as List).length,
    );
  }

  // Derived RN specific colors
  final Color _navy = const Color(0xFF0A1324);
  final Color _navyLight = const Color(0xFF1D2436);
  final Color _orangeLight = const Color(0xFFFFB057);
  final Color _riskLow = const Color(0xFF10B981);
  final Color _riskMedium = const Color(0xFFF59E0B);
  final Color _riskHigh = const Color(0xFFEF4444);
  final Color _textSecondary = const Color(0xFF64748B);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          _buildHeader(),
          Expanded(child: _buildScrollView()),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [_navy, _navyLight],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 16,
        bottom: 24,
        left: 20,
        right: 20,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'SafeSign AI',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Legal Risk Detective',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white.withValues(alpha: 0.8),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  IconButton(
                    icon: const Icon(
                      CupertinoIcons.time,
                      color: Colors.white,
                      size: 24,
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        CupertinoPageRoute(
                          builder: (_) => const HistoryScreen(),
                        ),
                      );
                    },
                  ),
                  IconButton(
                    icon: const Icon(
                      CupertinoIcons.settings,
                      color: Colors.white,
                      size: 24,
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        CupertinoPageRoute(
                          builder: (_) => const SettingsScreen(),
                        ),
                      );
                    },
                  ),
                  IconButton(
                    icon: const Icon(
                      CupertinoIcons.person_crop_circle,
                      color: Colors.white,
                      size: 26,
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        CupertinoPageRoute(
                          builder: (_) => const ProfileScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  value: _scans.length.toString(),
                  label: 'Scans',
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildStatCard(
                  value: _scans.isNotEmpty ? _avgRisk.toString() : '-',
                  label: 'Avg Risk',
                  color: _avgRisk <= 3
                      ? _riskLow
                      : _avgRisk <= 6
                      ? _riskMedium
                      : _riskHigh,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildStatCard(
                  value: _totalFlags.toString(),
                  label: 'Red Flags',
                  color: _totalFlags > 0 ? _riskHigh : _riskLow,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required String value,
    required String label,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label.toUpperCase(),
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: Colors.white.withValues(alpha: 0.7),
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScrollView() {
    return ListView(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(context).padding.bottom + 20,
      ),
      children: [
        // Scan Button
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              CupertinoPageRoute(builder: (_) => const ScanScreen()),
            );
          },
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: AppColors.accent.withValues(alpha: 0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
              gradient: LinearGradient(
                colors: [AppColors.accent, _orangeLight],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      CupertinoIcons.viewfinder,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Scan Contract',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Take a photo or upload a document',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.white.withValues(alpha: 0.8),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    CupertinoIcons.chevron_forward,
                    color: Colors.white.withValues(alpha: 0.7),
                    size: 24,
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 32),

        // Recent Scans Section
        if (_isLoading)
          const Padding(
            padding: EdgeInsets.only(top: 40),
            child: CupertinoActivityIndicator(radius: 16),
          )
        else if (_scans.isNotEmpty)
          _buildRecentScans()
        else
          _buildEmptyState(),

        const SizedBox(height: 24),

        // Info Cards
        Column(
          children: [
            _buildInfoCard(
              icon: CupertinoIcons.eye_fill,
              iconColor: AppColors.accent,
              title: 'AI-Powered Analysis',
              desc:
                  'Advanced AI reads every clause to find what you might miss',
            ),
            const SizedBox(height: 12),
            _buildInfoCard(
              icon: CupertinoIcons.lock_fill,
              iconColor: const Color(0xFF10B981),
              title: 'Privacy First',
              desc:
                  'Your contracts are analyzed but never stored on our servers',
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildRecentScans() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Recent Scans',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1E1E1E),
              ),
            ),
            if (_scans.length > 3)
              const Text(
                'See All',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.accent,
                ),
              ),
          ],
        ),
        const SizedBox(height: 12),
        // Mocking the ScanCard list
        Column(
          children: _scans.take(3).map((scan) {
            return Card(child: ListTile(title: Text('Scan \$scan')));
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40),
      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: Colors.grey.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              CupertinoIcons.shield_lefthalf_fill,
              size: 48,
              color: Color(0xFFCBD5E1),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'No contracts scanned yet',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1E1E1E),
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'Tap the scan button above to analyze your first contract and uncover hidden risks',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: _textSecondary,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String desc,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 6,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: iconColor, size: 24),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1E1E1E),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            desc,
            style: TextStyle(fontSize: 13, color: _textSecondary, height: 1.4),
          ),
        ],
      ),
    );
  }
}
