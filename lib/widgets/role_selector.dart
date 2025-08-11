import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../providers/auth_provider.dart';
import '../core/app_theme.dart';

class RoleSelector extends StatelessWidget {
  final UserRole selectedRole;
  final ValueChanged<UserRole> onRoleChanged;

  const RoleSelector({
    super.key,
    required this.selectedRole,
    required this.onRoleChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'اختر دورك',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        
        const SizedBox(height: 12),
        
        Row(
          children: UserRole.values.asMap().entries.map((entry) {
            final index = entry.key;
            final role = entry.value;
            final isSelected = selectedRole == role;
            
            return Expanded(
              child: GestureDetector(
                onTap: () => onRoleChanged(role),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: EdgeInsets.only(
                    left: index < UserRole.values.length - 1 ? 8 : 0,
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    gradient: isSelected ? _getRoleGradient(role) : null,
                    color: !isSelected ? Colors.white.withOpacity(0.1) : null,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected 
                          ? Colors.transparent 
                          : Colors.white.withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  child: Column(
                    children: [
                      Icon(
                        _getRoleIcon(role),
                        color: Colors.white,
                        size: 24,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _getRoleDisplayName(role),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ).animate(delay: Duration(milliseconds: index * 100))
               .scale(begin: const Offset(0.8, 0.8))
               .fadeIn(),
            );
          }).toList(),
        ),
      ],
    );
  }

  LinearGradient _getRoleGradient(UserRole role) {
    switch (role) {
      case UserRole.student:
        return AppTheme.studentGradient;
      case UserRole.teacher:
        return AppTheme.teacherGradient;
      case UserRole.admin:
        return AppTheme.adminGradient;
    }
  }

  IconData _getRoleIcon(UserRole role) {
    switch (role) {
      case UserRole.student:
        return LucideIcons.graduationCap;
      case UserRole.teacher:
        return LucideIcons.bookOpen;
      case UserRole.admin:
        return LucideIcons.shield;
    }
  }

  String _getRoleDisplayName(UserRole role) {
    switch (role) {
      case UserRole.student:
        return 'طالب';
      case UserRole.teacher:
        return 'مدرس';
      case UserRole.admin:
        return 'مدير';
    }
  }
}