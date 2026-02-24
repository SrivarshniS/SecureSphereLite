import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../security_provider.dart';
import '../models.dart';
import '../widgets/activity_timeline_widget.dart';

class UserDashboard extends StatelessWidget {
  const UserDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final security = Provider.of<SecurityProvider>(context);
    final user = security.currentUser!;

    return Scaffold(
      appBar: AppBar(
        title: const Text('IDENTITY PORTAL', style: TextStyle(letterSpacing: 2)),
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
            // Welcome Section
            _buildProfileHeader(context, user),
            const SizedBox(height: 24),
            
            // Risk Level Card
            _buildRiskCard(context, security.systemRisk, security.isUnderAttack),
            const SizedBox(height: 24),
            
            // Actions Section
            if (user.role == UserRole.user)
              _buildAccessRequestCard(context, security)
            else
              _buildAdminStatusCard(context),
            
            const SizedBox(height: 32),
            const ActivityTimelineWidget(),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context, User user) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: const Color(0xFF00E5FF).withOpacity(0.1),
            child: const Icon(LucideIcons.user, color: Color(0xFF00E5FF), size: 30),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'IDENTITY VERIFIED',
                  style: TextStyle(color: const Color(0xFF00E5FF), fontSize: 10, letterSpacing: 1.5, fontWeight: FontWeight.bold),
                ),
                Text(
                  user.name,
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                Text(
                  user.email,
                  style: const TextStyle(color: Colors.white54, fontSize: 13),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: user.role == UserRole.admin ? Colors.purple.withOpacity(0.2) : Colors.white10,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: user.role == UserRole.admin ? Colors.purple : Colors.white24),
            ),
            child: Text(
              user.role.name.toUpperCase(),
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: user.role == UserRole.admin ? Colors.purpleAccent : Colors.white70,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRiskCard(BuildContext context, RiskLevel risk, bool underAttack) {
    Color riskColor;
    String label;
    switch (risk) {
      case RiskLevel.high:
        riskColor = Colors.redAccent;
        label = "CRITICAL RISK DETECTED";
        break;
      case RiskLevel.medium:
        riskColor = Colors.orangeAccent;
        label = "ELEVATED SYSTEM RISK";
        break;
      case RiskLevel.low:
        riskColor = const Color(0xFF00E5FF);
        label = "SYSTEM SECURE / NO THREATS";
        break;
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: riskColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: riskColor.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(underAttack ? LucideIcons.alertTriangle : LucideIcons.shield, color: riskColor, size: 18),
              const SizedBox(width: 8),
              Text(
                label,
                style: TextStyle(color: riskColor, fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 1),
              ),
            ],
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: risk == RiskLevel.high ? 1.0 : (risk == RiskLevel.medium ? 0.6 : 0.2),
            backgroundColor: Colors.white10,
            valueColor: AlwaysStoppedAnimation<Color>(riskColor),
          ),
        ],
      ),
    );
  }

  Widget _buildAccessRequestCard(BuildContext context, SecurityProvider security) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [const Color(0xFF161B22), Colors.purple.withOpacity(0.05)],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.purple.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'GOVERNANCE / ACCESS UPGRADE',
            style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 1),
          ),
          const SizedBox(height: 8),
          const Text(
            'You current identity has limited permissions. Request administrative tokens to access management features.',
            style: TextStyle(color: Colors.white38, fontSize: 13),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              icon: const Icon(LucideIcons.key, size: 16),
              label: const Text('REQUEST ADMIN ACCESS'),
              onPressed: () {
                security.requestAdminAccess();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Access request queued for administrator review.')),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAdminStatusCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF00E5FF).withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF00E5FF).withOpacity(0.2)),
      ),
      child: const Row(
        children: [
          Icon(LucideIcons.badgeCheck, color: Color(0xFF00E5FF), size: 24),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'PRIVILEGED ACCESS ENABLED',
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                ),
                Text(
                  'Your identity has full administrative governance over the platform.',
                  style: TextStyle(color: Colors.white54, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
