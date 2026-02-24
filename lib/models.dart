enum UserRole { admin, user }

enum RequestStatus { pending, approved, rejected }

enum RiskLevel { low, medium, high }

class User {
  final String id;
  final String name;
  final String email;
  UserRole role;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
  });
}

class AccessRequest {
  final String id;
  final String userId;
  final String userName;
  final UserRole requestedRole;
  RequestStatus status;
  final DateTime timestamp;

  AccessRequest({
    required this.id,
    required this.userId,
    required this.userName,
    required this.requestedRole,
    this.status = RequestStatus.pending,
    required this.timestamp,
  });
}

class AuditLog {
  final String id;
  final String message;
  final DateTime timestamp;
  final RiskLevel impact;

  AuditLog({
    required this.id,
    required this.message,
    required this.timestamp,
    required this.impact,
  });
}
