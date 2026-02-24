import 'package:flutter/material.dart';
import 'models.dart';
import 'dart:async';

class SecurityProvider with ChangeNotifier {
  final List<User> _users = [
    User(id: '1', name: 'Admin User', email: 'admin@test.com', role: UserRole.admin),
    User(id: '2', name: 'Standard User', email: 'user@test.com', role: UserRole.user),
    User(id: '3', name: 'Security Analyst', email: 'analyst@test.com', role: UserRole.user),
    User(id: '4', name: 'Priya Sharma', email: 'priya.sharma@test.com', role: UserRole.user),
    User(id: '5', name: 'Arjun Patel', email: 'arjun.patel@test.com', role: UserRole.user),
    User(id: '6', name: 'Meera Nair', email: 'meera.nair@test.com', role: UserRole.user),
    User(id: '7', name: 'Rahul Verma', email: 'rahul.verma@test.com', role: UserRole.user),
    User(id: '8', name: 'Sneha Iyer', email: 'sneha.iyer@test.com', role: UserRole.user),
    User(id: '9', name: 'Karthik Reddy', email: 'karthik.reddy@test.com', role: UserRole.user),
    User(id: '10', name: 'Ananya Gupta', email: 'ananya.gupta@test.com', role: UserRole.user),
    User(id: '11', name: 'Srivarshni', email: 'srivarshni@gmail.com', role: UserRole.user),
    User(id: '12', name: 'Tharun', email: 'tharun@gmail.com', role: UserRole.user),
    User(id: '13', name: 'Prashanth', email: 'prashanth@gmail.com', role: UserRole.user),
    User(id: '14', name: 'Prasanth', email: 'prasanth@gmail.com', role: UserRole.user),
    User(id: '15', name: 'Kavya', email: 'kavya@gmail.com', role: UserRole.user),
    User(id: '16', name: 'Rohit', email: 'rohit@gmail.com', role: UserRole.user),
  ];

  final List<AccessRequest> _requests = [];
  final List<AuditLog> _logs = [];
  
  User? _currentUser;
  RiskLevel _systemRisk = RiskLevel.low;
  bool _isUnderAttack = false;

  // Getters
  User? get currentUser => _currentUser;
  List<User> get allUsers => _users;
  List<AccessRequest> get pendingRequests => _requests.where((r) => r.status == RequestStatus.pending).toList();
  List<AuditLog> get auditLogs => _logs.reversed.toList();
  RiskLevel get systemRisk => _systemRisk;
  bool get isUnderAttack => _isUnderAttack;

  // Authentication
  bool login(String email) {
    try {
      final user = _users.firstWhere((u) => u.email.toLowerCase() == email.toLowerCase());
      _currentUser = user;
      _systemRisk = (user.role == UserRole.admin) ? RiskLevel.high : RiskLevel.low;
      
      _addLog('User logged in: ${user.name} (${user.role.name})', 
        user.role == UserRole.admin ? RiskLevel.medium : RiskLevel.low);
      
      notifyListeners();
      return true;
    } catch (e) {
      return false;
    }
  }

  void logout() {
    _addLog('User logged out: ${_currentUser?.name}', RiskLevel.low);
    _currentUser = null;
    _systemRisk = RiskLevel.low;
    _isUnderAttack = false;
    notifyListeners();
  }

  // Access Management
  void requestAdminAccess() {
    if (_currentUser == null) return;
    
    final request = AccessRequest(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userId: _currentUser!.id,
      userName: _currentUser!.name,
      requestedRole: UserRole.admin,
      timestamp: DateTime.now(),
    );
    
    _requests.add(request);
    _addLog('Access request submitted by ${_currentUser!.name}', RiskLevel.low);
    notifyListeners();
  }

  void handleRequest(String requestId, bool approve) {
    final index = _requests.indexWhere((r) => r.id == requestId);
    if (index == -1) return;

    final request = _requests[index];
    request.status = approve ? RequestStatus.approved : RequestStatus.rejected;

    if (approve) {
      final userIndex = _users.indexWhere((u) => u.id == request.userId);
      if (userIndex != -1) {
        _users[userIndex].role = UserRole.admin;
        _addLog('Admin access APPROVED for ${request.userName}', RiskLevel.medium);
      }
    } else {
      _addLog('Admin access REJECTED for ${request.userName}', RiskLevel.low);
    }

    notifyListeners();
  }

  void simulateAttack() {
    _isUnderAttack = true;
    _systemRisk = RiskLevel.high;
    _addLog('CRITICAL: Brute force attack detected on authentication gateway!', RiskLevel.high);
    
    Timer(const Duration(seconds: 10), () {
      _isUnderAttack = false;
      _systemRisk = (_currentUser?.role == UserRole.admin) ? RiskLevel.high : RiskLevel.low;
      _addLog('Security alert resolved. System standing down.', RiskLevel.medium);
      notifyListeners();
    });

    notifyListeners();
  }

  void _addLog(String message, RiskLevel impact) {
    _logs.add(AuditLog(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      message: message,
      timestamp: DateTime.now(),
      impact: impact,
    ));
  }
}
