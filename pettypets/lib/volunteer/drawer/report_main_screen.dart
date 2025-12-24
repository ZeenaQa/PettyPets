import 'package:flutter/material.dart';
import 'reportScreens/lost_report_screen.dart';
import 'reportScreens/safety_report_screen.dart';
import 'reportScreens/damage_report_screen.dart';
import 'reportScreens/complaint_screen.dart';
import 'package:pettypets/widgets/shared_widgets.dart';

class ReportMainScreen extends StatelessWidget {
  const ReportMainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reports')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          SectionHeader(title: 'Reports'),
          _ReportTile(title: 'Lost Report', screen: LostReportScreen()),
          _ReportTile(title: 'Help case report', screen: SafetyReportScreen()),
          _ReportTile(title: 'Missing Pet', screen: DamageReportScreen()),
          _ReportTile(title: 'Complaint', screen: ComplaintScreen()),
        ],
      ),
    );
  }
}

class _ReportTile extends StatelessWidget {
  final String title;
  final Widget screen;
  const _ReportTile({required this.title, required this.screen});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: const Icon(Icons.report, color: AppColors.navy),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: const Text('Tap to open report form'),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => screen)),
      ),
    );
  }
}
