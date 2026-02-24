import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../security_provider.dart';
import '../models.dart';

class ActivityTimelineWidget extends StatelessWidget {
  const ActivityTimelineWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final security = Provider.of<SecurityProvider>(context);
    final logs = security.auditLogs;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(LucideIcons.history, size: 20, color: Color(0xFF00E5FF)),
            const SizedBox(width: 8),
            Text(
              'AUDIT LOGS / ACTIVITY',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                letterSpacing: 1.5,
                fontWeight: FontWeight.bold,
                color: Colors.white70,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (logs.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Text('No recent activity detected.', style: TextStyle(color: Colors.white38)),
          )
        else
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: logs.length > 5 ? 5 : logs.length,
            itemBuilder: (context, index) {
              final log = logs[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      children: [
                        Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: _getRiskColor(log.impact),
                            boxShadow: [
                              BoxShadow(
                                color: _getRiskColor(log.impact).withOpacity(0.5),
                                blurRadius: 4,
                              ),
                            ],
                          ),
                        ),
                        if (index != (logs.length > 5 ? 4 : logs.length - 1))
                          Container(
                            width: 2,
                            height: 30,
                            color: Colors.white10,
                          ),
                      ],
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            log.message,
                            style: const TextStyle(fontSize: 13, color: Colors.white),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _formatTime(log.timestamp),
                            style: const TextStyle(fontSize: 11, color: Colors.white38),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
      ],
    );
  }

  Color _getRiskColor(RiskLevel risk) {
    switch (risk) {
      case RiskLevel.high: return Colors.redAccent;
      case RiskLevel.medium: return Colors.orangeAccent;
      case RiskLevel.low: return const Color(0xFF00E5FF);
    }
  }

  String _formatTime(DateTime time) {
    return "${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}:${time.second.toString().padLeft(2, '0')}";
  }
}
