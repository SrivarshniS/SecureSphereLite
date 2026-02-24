import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../security_provider.dart';
import '../models.dart';
import 'admin_dashboard.dart';
import 'user_dashboard.dart';

class DashboardWrapper extends StatelessWidget {
  const DashboardWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final security = Provider.of<SecurityProvider>(context);
    final user = security.currentUser;

    if (user == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (user.role == UserRole.admin) {
      return const AdminDashboard();
    } else {
      return const UserDashboard();
    }
  }
}
