import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F5F7),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(CupertinoIcons.back, color: Color(0xFF0A1324)),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Privacy Policy',
          style: TextStyle(
            color: Color(0xFF0A1324),
            fontWeight: FontWeight.w700,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(
          left: 20.0,
          right: 20.0,
          top: 16.0,
          bottom: 40.0,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text(
                'Effective Date: February 2026',
                style: TextStyle(
                  color: Color(0xFF64748B),
                  fontWeight: FontWeight.w500,
                  fontSize: 13,
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'SafeSign AI ("we", "our", or "us") is committed to protecting your privacy. This Privacy Policy explains how we collect, use, disclose, and safeguard your information when you use our mobile application.',
              style: TextStyle(
                fontSize: 15,
                color: Color(0xFF64748B),
                height: 1.46,
              ),
            ),
            const SizedBox(height: 24),
            _buildSection(
              title: '1. Information We Collect',
              content:
                  'We collect information that you provide directly to us, including your name, email address, and account credentials when you create an account. When you use our contract scanning feature, the document image is temporarily processed by our AI service to generate an analysis. We do not permanently store the raw contract text or images on our servers.',
            ),
            _buildSection(
              title: '2. How We Use Your Information',
              content:
                  'We use the information we collect to: provide, maintain, and improve our services; process and analyze your contract documents; send you technical notices and support messages; respond to your comments and questions; and comply with legal obligations.',
            ),
            _buildSection(
              title: '3. Data Processing',
              content:
                  'Contract images and text are sent to our AI processing service (powered by OpenAI) solely for the purpose of generating your contract analysis. This data is processed in real-time and is not permanently stored on our servers. The analysis results are stored locally on your device.',
            ),
            _buildSection(
              title: '4. Data Storage',
              content:
                  'Your scan history, analysis results, and account preferences are stored locally on your device using encrypted storage. We do not maintain a copy of your contract analyses on our servers. You can delete all locally stored data at any time through the Settings screen.',
            ),
            _buildSection(
              title: '5. Data Sharing',
              content:
                  'We do not sell, trade, or otherwise transfer your personal information to third parties. We may share information with our AI processing partners solely for the purpose of providing the contract analysis service, subject to their own privacy policies.',
            ),
            _buildSection(
              title: '6. PII Protection',
              content:
                  'Our AI is instructed to ignore and redact Sensitive Personal Information such as Social Security Numbers, bank account numbers, and other PII that may appear in scanned contracts. However, we recommend redacting such information before scanning when possible.',
            ),
            _buildSection(
              title: '7. Your Rights (GDPR/CCPA)',
              content:
                  "You have the right to: access the personal data we hold about you; request correction of inaccurate data; request deletion of all your data ('Delete All Data' option in Settings); opt out of any data processing; and receive a copy of your data in a portable format. To exercise any of these rights, use the Delete All Data feature in Settings or contact us.",
            ),
            _buildSection(
              title: '8. Security',
              content:
                  'We implement appropriate technical and organizational measures to protect your personal information. All data transmissions between the app and our servers are encrypted using SSL/TLS. Local data is stored using encrypted storage mechanisms.',
            ),
            _buildSection(
              title: '9. Children\'s Privacy',
              content:
                  'SafeSign AI is not intended for use by individuals under the age of 18. We do not knowingly collect personal information from children under 18.',
            ),
            _buildSection(
              title: '10. Changes to This Policy',
              content:
                  'We may update this Privacy Policy from time to time. We will notify you of any changes by posting the new Privacy Policy within the app. You are advised to review this Privacy Policy periodically for any changes.',
            ),
            _buildSection(
              title: '11. Contact Us',
              content:
                  'If you have questions about this Privacy Policy, please contact us through the app\'s support feature or email us at privacy@safesign.ai.',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({required String title, required String content}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            content,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF64748B),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
