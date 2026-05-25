import 'package:equatable/equatable.dart';
import 'package:student_management_system/core/enums/user_role.dart';

class UserEntity extends Equatable {
  final String id;
  final String email;
  final String? phoneNumber;
  final String firstName;
  final String lastName;
  final UserRole role;
  final String? avatarUrl;
  final DateTime? dateOfBirth;
  final String? address;
  final String? parentId; // For students
  final List<String>? studentIds; // For parents
  final List<String>? classIds; // For teachers
  final String? schoolId;
  final bool isActive;
  final bool isVerified;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Map<String, dynamic>? metadata;

  const UserEntity({
    required this.id,
    required this.email,
    this.phoneNumber,
    required this.firstName,
    required this.lastName,
    required this.role,
    this.avatarUrl,
    this.dateOfBirth,
    this.address,
    this.parentId,
    this.studentIds,
    this.classIds,
    this.schoolId,
    this.isActive = true,
    this.isVerified = false,
    required this.createdAt,
    required this.updatedAt,
    this.metadata,
  });

  String get fullName => '$firstName $lastName';
  String get displayName => '$firstName $lastName';
  String get initials => '${firstName[0]}${lastName[0]}'.toUpperCase();

  bool get isStudent => role == UserRole.student;
  bool get isParent => role == UserRole.parent;
  bool get isTeacher => role == UserRole.teacher;
  bool get isAdmin => role == UserRole.admin;

  UserEntity copyWith({
    String? id,
    String? email,
    String? phoneNumber,
    String? firstName,
    String? lastName,
    UserRole? role,
    String? avatarUrl,
    DateTime? dateOfBirth,
    String? address,
    String? parentId,
    List<String>? studentIds,
    List<String>? classIds,
    String? schoolId,
    bool? isActive,
    bool? isVerified,
    DateTime? createdAt,
    DateTime? updatedAt,
    Map<String, dynamic>? metadata,
  }) {
    return UserEntity(
      id: id ?? this.id,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      role: role ?? this.role,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      address: address ?? this.address,
      parentId: parentId ?? this.parentId,
      studentIds: studentIds ?? this.studentIds,
      classIds: classIds ?? this.classIds,
      schoolId: schoolId ?? this.schoolId,
      isActive: isActive ?? this.isActive,
      isVerified: isVerified ?? this.isVerified,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      metadata: metadata ?? this.metadata,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'phoneNumber': phoneNumber,
      'firstName': firstName,
      'lastName': lastName,
      'role': role.value,
      'avatarUrl': avatarUrl,
      'dateOfBirth': dateOfBirth?.toIso8601String(),
      'address': address,
      'parentId': parentId,
      'studentIds': studentIds,
      'classIds': classIds,
      'schoolId': schoolId,
      'isActive': isActive,
      'isVerified': isVerified,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'metadata': metadata,
    };
  }

  factory UserEntity.fromJson(Map<String, dynamic> json) {
    return UserEntity(
      id: json['id'] as String,
      email: json['email'] as String,
      phoneNumber: json['phoneNumber'] as String?,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      role: UserRole.fromString(json['role'] as String),
      avatarUrl: json['avatarUrl'] as String?,
      dateOfBirth: json['dateOfBirth'] != null
          ? DateTime.parse(json['dateOfBirth'] as String)
          : null,
      address: json['address'] as String?,
      parentId: json['parentId'] as String?,
      studentIds: (json['studentIds'] as List<dynamic>?)?.cast<String>(),
      classIds: (json['classIds'] as List<dynamic>?)?.cast<String>(),
      schoolId: json['schoolId'] as String?,
      isActive: json['isActive'] as bool? ?? true,
      isVerified: json['isVerified'] as bool? ?? false,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      metadata: json['metadata'] as Map<String, dynamic>?,
    );
  }

  @override
  List<Object?> get props => [
        id,
        email,
        phoneNumber,
        firstName,
        lastName,
        role,
        avatarUrl,
        dateOfBirth,
        address,
        parentId,
        studentIds,
        classIds,
        schoolId,
        isActive,
        isVerified,
        createdAt,
        updatedAt,
        metadata,
      ];
}