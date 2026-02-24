import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../security_provider.dart';
import '../models.dart';
import '../widgets/activity_timeline_widget.dart';
import 'users_list_screen.dart';
import 'requests_screen.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final security = Provider.of<SecurityProvider>(context);
    final user = security.currentUser!;

    return Scaffold(
      appBar: AppBar(
        title: const Text('ADMIN COMMAND CENTER', style: TextStyle(letterSpacing: 2)),
        actions: [
          IconButton(
            icon: const Icon(LucideIcons.logOut, size: 20),
            onPressed: () => security.logout(),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            if (security.isUnderAttack) _buildAttackAlert(context),
            
            _buildAnalyticsGrid(context, security),
            const SizedBox(height: 24),
            
            _buildControlPanel(context, security),
            const SizedBox(height: 32),
            
            const ActivityTimelineWidget(),
          ],
        ),
      ),
    );
  }

  Widget _buildAttackAlert(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.redAccent,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.redAccent.withOpacity(0.5), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: const Row(
        children: [
          Icon(LucideIcons.alertOctagon, color: Colors.white, size: 28),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'THREAT ALERT: ACTIVE ATTACK',
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                ),
                Text(
                  'System integrity is currently being tested. Automated countermeasures engaged.',
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnalyticsGrid(BuildContext context, SecurityProvider security) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1.5,
      children: [
        _buildStatCard(context, 'TOTAL USERS', security.allUsers.length.toString(), LucideIcons.users, const Color(0xFF00E5FF)),
        _buildStatCard(context, 'PENDING REQS', security.pendingRequests.length.toString(), LucideIcons.fileClock, Colors.orangeAccent),
        _buildRiskIndicatorCard(context, security.systemRisk),
        _buildStatCard(context, 'UPTIME', '99.98%', LucideIcons.activity, Colors.greenAccent),
      ],
    );
  }

  Widget _buildStatCard(BuildContext context, String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: 8),
          Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
          Text(label, style: const TextStyle(fontSize: 10, color: Colors.white38, letterSpacing: 1)),
        ],
      ),
    );
  }

  Widget _buildRiskIndicatorCard(BuildContext context, RiskLevel risk) {
    Color riskColor = risk == RiskLevel.high ? Colors.redAccent : (risk == RiskLevel.medium ? Colors.orangeAccent : Colors.greenAccent);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: riskColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: riskColor.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('RISK: ${risk.name.toUpperCase()}', style: TextStyle(color: riskColor, fontWeight: FontWeight.bold, fontSize: 12)),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: risk == RiskLevel.high ? 1.0 : (risk == RiskLevel.medium ? 0.6 : 0.2),
            backgroundColor: Colors.white10,
            valueColor: AlwaysStoppedAnimation<Color>(riskColor),
          ),
        ],
      ),
    );
  }

  Widget _buildControlPanel(BuildContext context, SecurityProvider security) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'GOVERNANCE CONTROLS',
          style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 1.5),
        ),
        const SizedBox(height: 16),
        _buildControlItem(
          context,
          'Identity Directory',
          'Manage all provisioned user accounts.',
          LucideIcons.contact,
          const Color(0xFF00E5FF),
          () => Navigator.push(context, MaterialPageRoute(builder: (_) => const UsersListScreen())),
        ),
        _buildControlItem(
          context,
          'Access Requests',
          'Review pending privilege escalations.',
          LucideIcons.key,
          Colors.purpleAccent,
          () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AccessRequestsScreen())),
        ),
        _buildControlItem(
          context,
          'Simulate External Pressure',
          'Trigger a brute-force attack simulation.',
          LucideIcons.zap,
          Colors.redAccent,
          () => security.simulateAttack(),
        ),
      ],
    );
  }

  Widget _buildControlItem(BuildContext context, String title, String sub, IconData icon, Color color, VoidCallback onTap) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon, color: color),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        subtitle: Text(sub, style: const TextStyle(fontSize: 12, color: Colors.white38)),
        trailing: const Icon(LucideIcons.chevronRight, size: 16, color: Colors.white24),
      ),
    );
  }
}
