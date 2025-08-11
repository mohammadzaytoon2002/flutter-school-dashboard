import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:go_router/go_router.dart';

import '../providers/app_provider.dart';
import '../providers/auth_provider.dart';
import '../core/app_theme.dart';
import '../widgets/glassmorphic_container.dart';

class AppSidebar extends StatefulWidget {
  const AppSidebar({super.key});

  @override
  State<AppSidebar> createState() => _AppSidebarState();
}

class _AppSidebarState extends State<AppSidebar>
    with TickerProviderStateMixin {
  late AnimationController _expandController;
  late AnimationController _hoverController;

  @override
  void initState() {
    super.initState();
    _expandController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _hoverController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    
    _expandController.forward();
  }

  @override
  void dispose() {
    _expandController.dispose();
    _hoverController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<AppProvider, AuthProvider>(
      builder: (context, appProvider, authProvider, child) {
        final isExpanded = appProvider.isSidebarExpanded;
        final user = authProvider.currentUser;
        
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: isExpanded ? 280 : 80,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(0),
              bottomLeft: Radius.circular(0),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(2, 0),
              ),
            ],
          ),
          child: Column(
            children: [
              // Header
              _buildHeader(isExpanded, user, appProvider),
              
              // User Info
              _buildUserInfo(isExpanded, user, authProvider),
              
              // Navigation
              Expanded(
                child: _buildNavigation(isExpanded, authProvider.userRole),
              ),
              
              // Footer
              _buildFooter(isExpanded, authProvider),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeader(bool isExpanded, User? user, AppProvider appProvider) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          // Logo
          Container(
            width: 48,
            height: 48,
            decoration: const BoxDecoration(
              gradient: AppTheme.primaryGradient,
              borderRadius: BorderRadius.all(Radius.circular(16)),
            ),
            child: const Icon(
              LucideIcons.graduationCap,
              color: Colors.white,
              size: 24,
            ),
          ).animate().scale().shimmer(delay: 1.seconds),
          
          if (isExpanded) ...[
            const SizedBox(width: 12),
            
            // Title
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ShaderMask(
                    shaderCallback: (bounds) => AppTheme.primaryGradient
                        .createShader(bounds),
                    child: Text(
                      'EduPortal',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    'إدارة مدرسية',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                    ),
                  ),
                ],
              ).animate().fadeIn().slideX(begin: -0.3),
            ),
          ],
          
          // Toggle Button
          IconButton(
            onPressed: () => appProvider.toggleSidebar(),
            icon: AnimatedRotation(
              turns: isExpanded ? 0 : 0.5,
              duration: const Duration(milliseconds: 300),
              child: const Icon(LucideIcons.chevronRight),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserInfo(bool isExpanded, User? user, AuthProvider authProvider) {
    if (user == null) return const SizedBox.shrink();
    
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: authProvider.getRoleGradient(),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          // Avatar
          CircleAvatar(
            radius: 20,
            backgroundColor: Colors.white.withOpacity(0.2),
            backgroundImage: user.avatar != null 
                ? NetworkImage(user.avatar!) 
                : null,
            child: user.avatar == null 
                ? Text(
                    user.name.isNotEmpty ? user.name[0] : 'U',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  )
                : null,
          ),
          
          if (isExpanded) ...[
            const SizedBox(width: 12),
            
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    user.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    authProvider.getRoleDisplayName(),
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 12,
                    ),
                  ),
                ],
              ).animate().fadeIn().slideX(begin: -0.3),
            ),
          ],
        ],
      ),
    ).animate().slideY(begin: -0.3).fadeIn();
  }

  Widget _buildNavigation(bool isExpanded, UserRole userRole) {
    final menuItems = _getMenuItems(userRole);
    
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      itemCount: menuItems.length,
      itemBuilder: (context, index) {
        final item = menuItems[index];
        final isActive = GoRouterState.of(context).fullPath == item.route;
        
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(vertical: 2),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () => context.go(item.route),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: isActive 
                      ? Theme.of(context).colorScheme.primary.withOpacity(0.1)
                      : null,
                ),
                child: Row(
                  children: [
                    // Icon
                    Icon(
                      item.icon,
                      color: isActive 
                          ? Theme.of(context).colorScheme.primary
                          : Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                      size: 20,
                    ),
                    
                    if (isExpanded) ...[
                      const SizedBox(width: 12),
                      
                      // Label
                      Expanded(
                        child: Text(
                          item.label,
                          style: TextStyle(
                            color: isActive 
                                ? Theme.of(context).colorScheme.primary
                                : Theme.of(context).colorScheme.onSurface,
                            fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
                          ),
                        ),
                      ),
                      
                      // Badge
                      if (item.badge > 0)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            item.badge > 9 ? '9+' : item.badge.toString(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ).animate(delay: Duration(milliseconds: index * 50))
         .slideX(begin: -0.3)
         .fadeIn();
      },
    );
  }

  Widget _buildFooter(bool isExpanded, AuthProvider authProvider) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Settings
          _buildFooterItem(
            icon: LucideIcons.settings,
            label: 'الإعدادات',
            isExpanded: isExpanded,
            onTap: () {},
          ),
          
          const SizedBox(height: 8),
          
          // Logout
          _buildFooterItem(
            icon: LucideIcons.logOut,
            label: 'تسجيل الخروج',
            isExpanded: isExpanded,
            isDestructive: true,
            onTap: () => authProvider.logout(),
          ),
        ],
      ),
    );
  }

  Widget _buildFooterItem({
    required IconData icon,
    required String label,
    required bool isExpanded,
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Icon(
                icon,
                color: isDestructive 
                    ? Colors.red 
                    : Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                size: 20,
              ),
              
              if (isExpanded) ...[
                const SizedBox(width: 12),
                Text(
                  label,
                  style: TextStyle(
                    color: isDestructive 
                        ? Colors.red 
                        : Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  List<MenuItem> _getMenuItems(UserRole userRole) {
    final baseItems = [
      MenuItem(
        icon: LucideIcons.home,
        label: 'لوحة التحكم',
        route: '/dashboard',
        badge: 0,
      ),
      MenuItem(
        icon: LucideIcons.user,
        label: 'الملف الشخصي',
        route: '/profile',
        badge: 0,
      ),
      MenuItem(
        icon: LucideIcons.calendar,
        label: 'التقويم',
        route: '/calendar',
        badge: 3,
      ),
      MenuItem(
        icon: LucideIcons.messageSquare,
        label: 'الرسائل',
        route: '/messages',
        badge: 5,
      ),
    ];

    final roleSpecificItems = <UserRole, List<MenuItem>>{
      UserRole.student: [
        MenuItem(
          icon: LucideIcons.bookOpen,
          label: 'الواجبات',
          route: '/assignments',
          badge: 2,
        ),
        MenuItem(
          icon: LucideIcons.barChart3,
          label: 'درجاتي',
          route: '/grades',
          badge: 1,
        ),
      ],
      UserRole.teacher: [
        MenuItem(
          icon: LucideIcons.bookOpen,
          label: 'الواجبات',
          route: '/assignments',
          badge: 8,
        ),
        MenuItem(
          icon: LucideIcons.barChart3,
          label: 'كشف الدرجات',
          route: '/grades',
          badge: 0,
        ),
        MenuItem(
          icon: LucideIcons.clipboardList,
          label: 'الحضور',
          route: '/attendance',
          badge: 0,
        ),
      ],
      UserRole.admin: [
        MenuItem(
          icon: LucideIcons.bookOpen,
          label: 'الواجبات',
          route: '/assignments',
          badge: 12,
        ),
        MenuItem(
          icon: LucideIcons.barChart3,
          label: 'جميع الدرجات',
          route: '/grades',
          badge: 0,
        ),
        MenuItem(
          icon: LucideIcons.clipboardList,
          label: 'الحضور',
          route: '/attendance',
          badge: 0,
        ),
      ],
    };

    return [...baseItems, ...roleSpecificItems[userRole]!];
  }
}

class MenuItem {
  final IconData icon;
  final String label;
  final String route;
  final int badge;

  MenuItem({
    required this.icon,
    required this.label,
    required this.route,
    required this.badge,
  });
}