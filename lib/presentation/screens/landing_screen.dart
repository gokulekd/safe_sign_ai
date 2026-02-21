import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class LandingScreen extends StatelessWidget {
  final String appName = 'APP_NAME_PLACEHOLDER';
  final String appStoreLink = 'https://apps.apple.com/app/id982107779';
  final String playStoreLink =
      'https://play.google.com/store/apps/details?id=host.exp.exponent';
  final String deepLink = 'exps://EXPS_URL_PLACEHOLDER';

  const LandingScreen({super.key});

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Theme colors bridging the CSS
    final bgColor = isDark ? const Color(0xFF0D0D0D) : Colors.white;
    final titleColor = isDark
        ? const Color(0xFFF5F5F5)
        : const Color(0xFF111111);
    final subtitleColor = isDark
        ? const Color(0xFF999999)
        : const Color(0xFF666666);

    final stepBgColor = isDark
        ? const Color(0xFF1A1A1A)
        : const Color(0xFFFAFAFA);
    final stepBorderColor = isDark
        ? const Color(0xFF333333)
        : const Color(0xFFDDDDDD);

    return Scaffold(
      backgroundColor: bgColor,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 32),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  appName,
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.w600,
                    color: titleColor,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                Text(
                  'Preview this app on your phone',
                  style: TextStyle(fontSize: 16, color: subtitleColor),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final isDesktop = constraints.maxWidth >= 768;

                    if (isDesktop) {
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            child: _buildDownloadStep(
                              context,
                              isDark,
                              stepBgColor,
                              stepBorderColor,
                              titleColor,
                              subtitleColor,
                            ),
                          ),
                          const SizedBox(width: 28),
                          Expanded(child: _buildQrStep(context, isDark)),
                        ],
                      );
                    } else {
                      return Column(
                        children: [
                          _buildDownloadStep(
                            context,
                            isDark,
                            stepBgColor,
                            stepBorderColor,
                            titleColor,
                            subtitleColor,
                          ),
                          const SizedBox(height: 20),
                          _buildQrStep(context, isDark),
                        ],
                      );
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDownloadStep(
    BuildContext context,
    bool isDark,
    Color bgColor,
    Color borderColor,
    Color titleColor,
    Color subtitleColor,
  ) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isDark
                        ? const Color(0xFF666666)
                        : const Color(0xFF999999),
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  '1',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: isDark
                        ? const Color(0xFFBBBBBB)
                        : const Color(0xFF555555),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Text(
                'Download Expo Go',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: titleColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: Text(
              'Expo Go is a free app to test mobile apps',
              style: TextStyle(fontSize: 14, color: subtitleColor),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 16),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildStoreButton(
                icon: Icons.apple,
                label: 'App Store',
                url: appStoreLink,
                isDark: isDark,
              ),
              const SizedBox(height: 10),
              _buildStoreButton(
                icon: Icons.android,
                label: 'Google Play',
                url: playStoreLink,
                isDark: isDark,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStoreButton({
    required IconData icon,
    required String label,
    required String url,
    required bool isDark,
  }) {
    final bgColor = isDark ? const Color(0xFF222222) : Colors.white;
    final borderColor = isDark
        ? const Color(0xFF444444)
        : const Color(0xFFCCCCCC);
    final textColor = isDark
        ? const Color(0xFFE0E0E0)
        : const Color(0xFF333333);

    return InkWell(
      onTap: () => _launchUrl(url),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: borderColor),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 18, color: textColor),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: textColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQrStep(BuildContext context, bool isDark) {
    final bgColor = isDark ? const Color(0xFF111111) : const Color(0xFF333333);
    final borderColor = const Color(0xFF333333);

    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.5),
                  ),
                ),
                alignment: Alignment.center,
                child: const Text(
                  '2',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              const Text(
                'Scan QR Code',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: Text(
              "Use your phone's camera or Expo Go",
              style: TextStyle(
                fontSize: 14,
                color: Colors.white.withValues(alpha: 0.7),
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: QrImageView(
              data: deepLink,
              version: QrVersions.auto,
              size: 160,
              gapless: false,
              eyeStyle: const QrEyeStyle(
                eyeShape: QrEyeShape.circle,
                color: Color(0xFF333333),
              ),
              dataModuleStyle: const QrDataModuleStyle(
                dataModuleShape: QrDataModuleShape.circle,
                color: Color(0xFF333333),
              ),
            ),
          ),
          const SizedBox(height: 16),
          InkWell(
            onTap: () => _launchUrl(deepLink),
            borderRadius: BorderRadius.circular(8),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFFF0F0F0) : Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
              ),
              child: Text(
                'Open in Expo Go',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: isDark
                      ? const Color(0xFF111111)
                      : const Color(0xFF333333),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
