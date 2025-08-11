import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../providers/auth_provider.dart';
import '../widgets/glassmorphic_container.dart';
import '../core/app_theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, child) {
        final user = authProvider.currentUser;
        if (user == null) return const SizedBox.shrink();

        return Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  // Header
                  _buildHeader(context, user, authProvider),
                  
                  const SizedBox(height: 32),
                  
                  // Profile Info
                  _buildProfileInfo(context, user),
                  
                  const SizedBox(height: 24),
                  
                  // Stats
                  _buildStats(context, authProvider.userRole),
                  
                  const SizedBox(height: 24),
                  
                  // Settings
                  _buildSettings(context),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader(BuildContext context, User user, AuthProvider authProvider) {
    return GlassmorphicContainer(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          children: [
            // Avatar
            Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: authProvider.getRoleGradient(),
                    boxShadow: [
                      BoxShadow(
                        color: authProvider.getRoleGradient().colors.first.withOpacity(0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: CircleAvatar(
                    radius: 60,
                    backgroundColor: Colors.transparent,
                    backgroundImage: user.avatar != null ? NetworkImage(user.avatar!) : null,
                    child: user.avatar == null
                        ? Text(
                            user.name.isNotEmpty ? user.name[0] : 'U',
                            style: const TextStyle(
                              fontSize: 48,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          )
                        : null,
                  ),
                ),
                
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      LucideIcons.camera,
                      size: 20,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ),
              ],
            ).animate().scale().then().shimmer(),
            
            const SizedBox(height: 20),
            
            // Name
            Text(
              user.name,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ).animate(delay: 200.ms).fadeIn().slideY(begin: 0.3),
            
            const SizedBox(height: 8),
            
            // Role Badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                gradient: authProvider.getRoleGradient(),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                authProvider.getRoleDisplayName(),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ).animate(delay: 300.ms).scale(),
            
            const SizedBox(height: 16),
            
            // Email
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  LucideIcons.mail,
                  size: 16,
                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                ),
                const SizedBox(width: 8),
                Text(
                  user.email,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                  ),
                ),
              ],
            ).animate(delay: 400.ms).fadeIn().slideY(begin: 0.3),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileInfo(BuildContext context, User user) {
    return GlassmorphicContainer(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'المعلومات الشخصية',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            
            const SizedBox(height: 20),
            
            ...[
              _buildInfoItem(context, LucideIcons.user, 'الاسم الكامل', user.name),
              _buildInfoItem(context, LucideIcons.mail, 'البريد الإلكتروني', user.email),
              _buildInfoItem(context, LucideIcons.phone, 'رقم الهاتف', '+966 50 123 4567'),
              _buildInfoItem(context, LucideIcons.mapPin, 'العنوان', 'الرياض، المملكة العربية السعودية'),
              _buildInfoItem(context, LucideIcons.calendar, 'تاريخ الميلاد', '15 يناير 1995'),
            ].asMap().entries.map((entry) {
              return entry.value.animate(delay: Duration(milliseconds: 500 + entry.key * 100))
                      .slideX(begin: -0.3)
                      .fadeIn();
            }).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoItem(BuildContext context, IconData icon, String label, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              size: 20,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          
          const SizedBox(width: 16),
          
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStats(BuildContext context, UserRole userRole) {
    final stats = _getStatsForRole(userRole);
    
    return GlassmorphicContainer(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'الإحصائيات',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            
            const SizedBox(height: 20),
            
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 1.5,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: stats.length,
              itemBuilder: (context, index) {
                final stat = stats[index];
                return Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: stat.gradient,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        stat.icon,
                        color: Colors.white,
                        size: 24,
                      ),
                      const Spacer(),
                      Text(
                        stat.value,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        stat.label,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.8),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ).animate(delay: Duration(milliseconds: 800 + index * 100))
                 .scale()
                 .fadeIn();
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettings(BuildContext context) {
    final settings = [
      SettingItem(
        icon: LucideIcons.edit,
        title: 'تعديل المعلومات',
        subtitle: 'تحديث المعلومات الشخصية',
        onTap: () {},
      ),
      SettingItem(
        icon: LucideIcons.lock,
        title: 'تغيير كلمة المرور',
        subtitle: 'تحديث كلمة المرور',
        onTap: () {},
      ),
      SettingItem(
        icon: LucideIcons.bell,
        title: 'الإشعارات',
        subtitle: 'إدارة إعدادات الإشعارات',
        onTap: () {},
      ),
      SettingItem(
        icon: LucideIcons.moon,
        title: 'المظهر',
        subtitle: 'تبديل بين الوضع المضيء والداكن',
        onTap: () {},
      ),
    ];

    return GlassmorphicContainer(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'الإعدادات',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            
            const SizedBox(height: 20),
            
            ...settings.asMap().entries.map((entry) {
              final index = entry.key;
              final setting = entry.value;
              
              return Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: setting.onTap,
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    margin: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            setting.icon,
                            size: 20,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                        
                        const SizedBox(width: 16),
                        
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                setting.title,
                                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                setting.subtitle,
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                                ),
                              ),
                            ],
                          ),
                        ),
                        
                        Icon(
                          LucideIcons.chevronLeft,
                          size: 20,
                          color: Theme.of(context).colorScheme.onSurface.withOpacity(0.4),
                        ),
                      ],
                    ),
                  ),
                ),
              ).animate(delay: Duration(milliseconds: 1000 + index * 100))
               .slideX(begin: 0.3)
               .fadeIn();
            }).toList(),
          ],
        ),
      ),
    );
  }

  List<ProfileStat> _getStatsForRole(UserRole userRole) {
    switch (userRole) {
      case UserRole.student:
        return [
          ProfileStat(
            icon: LucideIcons.bookOpen,
            label: 'المقررات',
            value: '6',
            gradient: AppTheme.primaryGradient,
          ),
          ProfileStat(
            icon: LucideIcons.award,
            label: 'الدرجة',
            value: '91%',
            gradient: AppTheme.successGradient,
          ),
          ProfileStat(
            icon: LucideIcons.calendar,
            label: 'الحضور',
            value: '94%',
            gradient: AppTheme.warningGradient,
          ),
          ProfileStat(
            icon: LucideIcons.target,
            label: 'الإنجازات',
            value: '12',
            gradient: AppTheme.secondaryGradient,
          ),
        ];
      case UserRole.teacher:
        return [
          ProfileStat(
            icon: LucideIcons.users,
            label: 'الطلاب',
            value: '150',
            gradient: AppTheme.primaryGradient,
          ),
          ProfileStat(
            icon: LucideIcons.bookOpen,
            label: 'المقررات',
            value: '4',
            gradient: AppTheme.successGradient,
          ),
          ProfileStat(
            icon: LucideIcons.calendar,
            label: 'الحصص',
            value: '18',
            gradient: AppTheme.warningGradient,
          ),
          ProfileStat(
            icon: LucideIcons.star,
            label: 'التقييم',
            value: '4.8',
            gradient: AppTheme.secondaryGradient,
          ),
        ];
      case UserRole.admin:
        return [
          ProfileStat(
            icon: LucideIcons.users,
            label: 'المستخدمين',
            value: '1335',
            gradient: AppTheme.primaryGradient,
          ),
          ProfileStat(
            icon: LucideIcons.building,
            label: 'الفصول',
            value: '45',
            gradient: AppTheme.successGradient,
          ),
          ProfileStat(
            icon: LucideIcons.barChart3,
            label: 'التقارير',
            value: '128',
            gradient: AppTheme.warningGradient,
          ),
          ProfileStat(
            icon: LucideIcons.shield,
            label: 'الأمان',
            value: '99%',
            gradient: AppTheme.secondaryGradient,
          ),
        ];
    }
  }
}

class ProfileStat {
  final IconData icon;
  final String label;
  final String value;
  final LinearGradient gradient;

  ProfileStat({
    required this.icon,
    required this.label,
    required this.value,
    required this.gradient,
  });
}

class SettingItem {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  SettingItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });
}