import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:safe_sign_ai/core/theme/app_colors.dart';

// Mock model for ScanRecord
class ScanRecord {
  final String id;
  final String contractType;
  final DateTime date;

  ScanRecord({
    required this.id,
    required this.contractType,
    required this.date,
  });
}

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  // Mock data
  List<ScanRecord> scans = [
    ScanRecord(
      id: '1',
      contractType: 'NDA',
      date: DateTime.now().subtract(const Duration(days: 1)),
    ),
    ScanRecord(
      id: '2',
      contractType: 'Employment Agreement',
      date: DateTime.now().subtract(const Duration(days: 2)),
    ),
  ];

  void _deleteScan(String id) {
    setState(() {
      scans.removeWhere((scan) => scan.id == id);
    });
  }

  void _handleDelete(ScanRecord scan) {
    HapticFeedback.mediumImpact();
    showDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: const Text('Delete Scan'),
        content: Text(
          'Remove this ${scan.contractType} scan from your history?',
        ),
        actions: [
          CupertinoDialogAction(
            child: const Text('Cancel'),
            onPressed: () => Navigator.pop(context),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () {
              Navigator.pop(context);
              _deleteScan(scan.id);
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(CupertinoIcons.back, color: Color(0xFF1E1E1E)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Scan History',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1E1E1E),
          ),
        ),
        centerTitle: true,
      ),
      body: scans.isEmpty ? _buildEmptyState() : _buildList(),
    );
  }

  Widget _buildList() {
    return ListView.separated(
      padding: const EdgeInsets.only(left: 20, right: 20, top: 20, bottom: 40),
      itemCount: scans.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final item = scans[index];
        return GestureDetector(
          onLongPress: () => _handleDelete(item),
          onTap: () {
            HapticFeedback.lightImpact();
            // Navigate to scan detail using Navigator if needed
          },
          child: _ScanCard(scan: item),
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.grey.withValues(
                  alpha: 0.2,
                ), // Colors.border approximation
                shape: BoxShape.circle,
              ),
              child: const Icon(
                CupertinoIcons.doc_text,
                size: 48,
                color: Color(0xFF94A3B8), // Colors.textLight approximation
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'No scans yet',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1E1E1E),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Your contract scan history will appear here. Long-press any scan to delete it.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF64748B), // Colors.textSecondary approximation
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ScanCard extends StatelessWidget {
  final ScanRecord scan;

  const _ScanCard({required this.scan});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.accent.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              CupertinoIcons.doc_text_fill,
              color: AppColors.accent,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  scan.contractType,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1E1E1E),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${scan.date.day.toString().padLeft(2, '0')}/${scan.date.month.toString().padLeft(2, '0')}/${scan.date.year}',
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF64748B),
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            CupertinoIcons.chevron_forward,
            color: Color(0xFFCBD5E1),
            size: 20,
          ),
        ],
      ),
    );
  }
}
