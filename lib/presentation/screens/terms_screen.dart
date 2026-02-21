import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:safe_sign_ai/core/theme/app_colors.dart';

class TermsAndConditionsScreen extends StatelessWidget {
  const TermsAndConditionsScreen({super.key});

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
          'Terms & Conditions',
          style: TextStyle(
            color: Color(0xFF0A1324),
            fontWeight: FontWeight.w700,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'Effective Date: February 2026',
                style: TextStyle(
                  color: Color(0xFF64748B),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFFDECDA), // Light Orange/Brown bg
                borderRadius: BorderRadius.circular(12),
                border: const Border(
                  left: BorderSide(color: AppColors.accent, width: 4),
                ),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.error_outline_rounded,
                    color: AppColors.accent,
                    size: 20,
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'SafeSign AI provides information, not legal advice. Always consult a qualified attorney for important legal decisions.',
                      style: TextStyle(
                        color: Color(0xFF1E293B),
                        fontWeight: FontWeight.w500,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            _buildSection(
              title: '1. Acceptance of Terms',
              content:
                  'By downloading, installing, or using SafeSign AI, you agree to be bound by these Terms and Conditions. If you do not agree to these terms, do not use the application.',
            ),
            _buildSection(
              title: '2. Description of Service',
              content:
                  'SafeSign AI is a mobile application that uses artificial intelligence to analyze contracts and legal documents. The service provides risk assessments, identifies potential red flags, hidden fees, auto-renewal clauses, and provides suggested negotiation approaches. The app includes both free and paid subscription tiers.',
            ),
            _buildSection(
              title: '3. Legal Disclaimer',
              content:
                  'SafeSign AI provides INFORMATION, NOT LEGAL ADVICE. The analysis provided by our AI is for informational and educational purposes only and should not be considered a substitute for professional legal counsel. We make no guarantees about the accuracy, completeness, or reliability of any analysis. You should always consult with a qualified attorney before signing any legal document, especially those involving significant financial commitments or legal obligations. SafeSign AI, its developers, and affiliates shall not be held liable for any decisions made based on the information provided by this application.',
            ),
            _buildSection(
              title: '4. User Accounts',
              content:
                  'You are responsible for maintaining the confidentiality of your account credentials. You agree to provide accurate and complete information when creating your account. You are solely responsible for all activities that occur under your account.',
            ),
            _buildSection(
              title: '5. Subscription Plans',
              content:
                  'SafeSign AI offers a Free tier and a Pro subscription (\$4.99/month). Free users receive 1 basic scan per month with risk score only. Pro subscribers receive unlimited scans with full analysis features including red flag detection, hidden fee identification, AI negotiation scripts, and more. Subscriptions auto-renew unless cancelled at least 24 hours before the end of the current billing period.',
            ),
            _buildSection(
              title: '6. Cancellation & Refunds',
              content:
                  'You may cancel your subscription at any time through your device\'s subscription management settings. Cancellation will take effect at the end of the current billing period. We do not provide refunds for partial billing periods. Free trial periods, if offered, will convert to paid subscriptions unless cancelled before the trial ends.',
            ),
            _buildSection(
              title: '7. Acceptable Use',
              content:
                  'You agree not to: use the service for any illegal purpose; upload content that infringes on intellectual property rights; attempt to reverse engineer or compromise the security of the application; use automated systems to access the service; share your account credentials with others; or use the service to provide legal advice to third parties.',
            ),
            _buildSection(
              title: '8. Intellectual Property',
              content:
                  'All content, features, and functionality of SafeSign AI, including but not limited to text, graphics, logos, and software, are the exclusive property of SafeSign AI and are protected by copyright, trademark, and other intellectual property laws.',
            ),
            _buildSection(
              title: '9. Limitation of Liability',
              content:
                  'To the maximum extent permitted by law, SafeSign AI shall not be liable for any indirect, incidental, special, consequential, or punitive damages, including but not limited to loss of profits, data, or other intangible losses resulting from your use or inability to use the service.',
            ),
            _buildSection(
              title: '10. Data Handling',
              content:
                  'Your use of SafeSign AI is also governed by our Privacy Policy. By using the service, you consent to the collection and use of information as described in our Privacy Policy. Contract images are processed in real-time and are not permanently stored on our servers.',
            ),
            _buildSection(
              title: '11. Modifications',
              content:
                  'We reserve the right to modify these Terms at any time. We will notify users of material changes through the application. Your continued use of the service after such modifications constitutes acceptance of the updated terms.',
            ),
            _buildSection(
              title: '12. Governing Law',
              content:
                  'These Terms shall be governed by and construed in accordance with the laws of the jurisdiction in which SafeSign AI operates, without regard to conflict of law provisions.',
            ),
            _buildSection(
              title: '13. Contact',
              content:
                  'For questions about these Terms and Conditions, please contact us at legal@safesign.ai.',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({required String title, required String content}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            content,
            style: const TextStyle(
              fontSize: 15,
              color: Color(0xFF64748B),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
