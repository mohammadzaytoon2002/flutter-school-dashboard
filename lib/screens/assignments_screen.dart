import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../providers/auth_provider.dart';
import '../widgets/glassmorphic_container.dart';
import '../core/app_theme.dart';

class AssignmentsScreen extends StatefulWidget {
  const AssignmentsScreen({super.key});

  @override
  State<AssignmentsScreen> createState() => _AssignmentsScreenState();
}

class _AssignmentsScreenState extends State<AssignmentsScreen>
    with TickerProviderStateMixin {
  late AnimationController _cardController;
  String _selectedFilter = 'الكل';
  
  @override
  void initState() {
    super.initState();
    _cardController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _cardController.forward();
  }

  @override
  void dispose() {
    _cardController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, child) {
        return Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                // Header
                _buildHeader(authProvider.userRole),
                
                // Filters
                _buildFilters(),
                
                // Content
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: _buildAssignmentsContent(authProvider.userRole),
                  ),
                ),
              ],
            ),
          ),
          floatingActionButton: _buildFloatingActionButton(authProvider.userRole),
        );
      },
    );
  }

  Widget _buildHeader(UserRole userRole) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Theme.of(context).colorScheme.primary.withOpacity(0.1),
            Colors.transparent,
          ],
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: AppTheme.primaryGradient,
              borderRadius: BorderRadius.circular(16),
              boxShadow: AppTheme.softShadow,
            ),
            child: const Icon(
              LucideIcons.bookOpen,
              color: Colors.white,
              size: 24,
            ),
          ).animate().scale().then().shimmer(),
          
          const SizedBox(width: 16),
          
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _getHeaderTitle(userRole),
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ).animate().fadeIn().slideX(begin: -0.3),
                
                Text(
                  _getHeaderSubtitle(userRole),
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                  ),
                ).animate(delay: 100.ms).fadeIn().slideX(begin: -0.3),
              ],
            ),
          ),
          
          // Stats
          _buildQuickStats(userRole),
        ],
      ),
    );
  }

  Widget _buildQuickStats(UserRole userRole) {
    final stats = _getQuickStats(userRole);
    
    return Row(
      children: stats.asMap().entries.map((entry) {
        final index = entry.key;
        final stat = entry.value;
        
        return Container(
          margin: EdgeInsets.only(left: index > 0 ? 16 : 0),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: stat.color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: stat.color.withOpacity(0.2)),
          ),
          child: Column(
            children: [
              Text(
                stat.value.toString(),
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: stat.color,
                ),
              ),
              Text(
                stat.label,
                style: TextStyle(
                  fontSize: 12,
                  color: stat.color.withOpacity(0.8),
                ),
              ),
            ],
          ),
        ).animate(delay: Duration(milliseconds: 200 + index * 100))
         .scale()
         .fadeIn();
      }).toList(),
    );
  }

  Widget _buildFilters() {
    final filters = ['الكل', 'معلقة', 'مكتملة', 'متأخرة', 'قيد المراجعة'];
    
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        itemBuilder: (context, index) {
          final filter = filters[index];
          final isSelected = _selectedFilter == filter;
          
          return GestureDetector(
            onTap: () => setState(() => _selectedFilter = filter),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: EdgeInsets.only(left: index > 0 ? 12 : 0),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                gradient: isSelected ? AppTheme.primaryGradient : null,
                color: !isSelected ? Colors.grey.withOpacity(0.1) : null,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected 
                      ? Colors.transparent 
                      : Colors.grey.withOpacity(0.3),
                ),
              ),
              child: Center(
                child: Text(
                  filter,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ).animate(delay: Duration(milliseconds: index * 50))
           .scale()
           .fadeIn();
        },
      ),
    );
  }

  Widget _buildAssignmentsContent(UserRole userRole) {
    switch (userRole) {
      case UserRole.student:
        return _buildStudentAssignments();
      case UserRole.teacher:
        return _buildTeacherAssignments();
      case UserRole.admin:
        return _buildAdminAssignments();
    }
  }

  Widget _buildStudentAssignments() {
    final assignments = [
      Assignment(
        title: 'مشروع الرياضيات - المعادلات التفاضلية',
        subject: 'الرياضيات',
        dueDate: DateTime.now().add(const Duration(days: 3)),
        status: AssignmentStatus.pending,
        description: 'حل مجموعة من المسائل المتعلقة بالمعادلات التفاضلية',
        grade: null,
        submissionDate: null,
        teacher: 'د. أحمد محمد',
      ),
      Assignment(
        title: 'تقرير الفيزياء - الحركة الدائرية',
        subject: 'الفيزياء',
        dueDate: DateTime.now().add(const Duration(days: 7)),
        status: AssignmentStatus.inProgress,
        description: 'كتابة تقرير مفصل عن الحركة الدائرية والقوة الطاردة المركزية',
        grade: null,
        submissionDate: null,
        teacher: 'أ. فاطمة الزهراء',
      ),
      Assignment(
        title: 'مقال الأدب العربي',
        subject: 'اللغة العربية',
        dueDate: DateTime.now().subtract(const Duration(days: 2)),
        status: AssignmentStatus.submitted,
        description: 'كتابة مقال تحليلي حول شعر المتنبي',
        grade: 85,
        submissionDate: DateTime.now().subtract(const Duration(days: 1)),
        teacher: 'أ. محمد العلي',
      ),
    ];

    return Column(
      children: assignments.asMap().entries.map((entry) {
        final index = entry.key;
        final assignment = entry.value;
        
        return _buildAssignmentCard(
          assignment,
          isStudent: true,
        ).animate(delay: Duration(milliseconds: 300 + index * 100))
         .slideY(begin: 0.3)
         .fadeIn();
      }).toList(),
    );
  }

  Widget _buildTeacherAssignments() {
    final assignments = [
      Assignment(
        title: 'امتحان الرياضيات الشهري',
        subject: 'الرياضيات - الصف الثالث الثانوي',
        dueDate: DateTime.now().add(const Duration(days: 5)),
        status: AssignmentStatus.published,
        description: 'امتحان شامل للوحدة الثالثة',
        submissionsCount: 24,
        totalStudents: 30,
        teacher: '',
      ),
      Assignment(
        title: 'مشروع الهندسة التطبيقية',
        subject: 'الرياضيات - الصف الثاني الثانوي',
        dueDate: DateTime.now().add(const Duration(days: 10)),
        status: AssignmentStatus.published,
        description: 'مشروع جماعي لتطبيق المفاهيم الهندسية',
        submissionsCount: 8,
        totalStudents: 25,
        teacher: '',
      ),
    ];

    return Column(
      children: assignments.asMap().entries.map((entry) {
        final index = entry.key;
        final assignment = entry.value;
        
        return _buildAssignmentCard(
          assignment,
          isStudent: false,
        ).animate(delay: Duration(milliseconds: 300 + index * 100))
         .slideY(begin: 0.3)
         .fadeIn();
      }).toList(),
    );
  }

  Widget _buildAdminAssignments() {
    return Column(
      children: [
        _buildOverviewCards(),
        const SizedBox(height: 24),
        _buildRecentAssignments(),
      ],
    );
  }

  Widget _buildOverviewCards() {
    final overviewData = [
      OverviewCard(
        title: 'إجمالي الواجبات',
        value: '248',
        change: '+12',
        icon: LucideIcons.bookOpen,
        color: Colors.blue,
      ),
      OverviewCard(
        title: 'معلقة',
        value: '64',
        change: '+8',
        icon: LucideIcons.clock,
        color: Colors.orange,
      ),
      OverviewCard(
        title: 'مكتملة',
        value: '184',
        change: '+4',
        icon: LucideIcons.checkCircle,
        color: Colors.green,
      ),
    ];

    return Row(
      children: overviewData.asMap().entries.map((entry) {
        final index = entry.key;
        final data = entry.value;
        
        return Expanded(
          child: Container(
            margin: EdgeInsets.only(left: index < overviewData.length - 1 ? 16 : 0),
            child: GlassmorphicContainer(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: data.color.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            data.icon,
                            color: data.color,
                            size: 20,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.green.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            data.change,
                            style: const TextStyle(
                              color: Colors.green,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      data.value,
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: data.color,
                      ),
                    ),
                    Text(
                      data.title,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ).animate(delay: Duration(milliseconds: 400 + index * 100))
           .scale()
           .fadeIn(),
        );
      }).toList(),
    );
  }

  Widget _buildRecentAssignments() {
    return GlassmorphicContainer(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'الواجبات الأخيرة',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            // Table headers would go here
            // Table content would go here with recent assignments data
            Center(
              child: Padding(
                padding: const EdgeInsets.all(40),
                child: Column(
                  children: [
                    Icon(
                      LucideIcons.bookOpen,
                      size: 64,
                      color: Theme.of(context).colorScheme.onSurface.withOpacity(0.3),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'عرض شامل للواجبات',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                      ),
                    ),
                    Text(
                      'إحصائيات ومراجعة جميع الواجبات في النظام',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onSurface.withOpacity(0.4),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    ).animate(delay: 600.ms).slideY(begin: 0.3).fadeIn();
  }

  Widget _buildAssignmentCard(Assignment assignment, {required bool isStudent}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: GlassmorphicContainer(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          assignment.title,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(
                              LucideIcons.book,
                              size: 16,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              assignment.subject,
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: Theme.of(context).colorScheme.primary,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  _buildStatusBadge(assignment.status),
                ],
              ),
              
              const SizedBox(height: 16),
              
              // Description
              Text(
                assignment.description,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                ),
              ),
              
              const SizedBox(height: 16),
              
              // Footer
              Row(
                children: [
                  // Due date
                  Icon(
                    LucideIcons.calendar,
                    size: 16,
                    color: _getDueDateColor(assignment.dueDate),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    _formatDate(assignment.dueDate),
                    style: TextStyle(
                      color: _getDueDateColor(assignment.dueDate),
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                    ),
                  ),
                  
                  const Spacer(),
                  
                  // Additional info based on role
                  if (isStudent) ...[
                    if (assignment.teacher.isNotEmpty) ...[
                      Icon(
                        LucideIcons.user,
                        size: 16,
                        color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        assignment.teacher,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
                        ),
                      ),
                    ],
                    if (assignment.grade != null) ...[
                      const SizedBox(width: 16),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              LucideIcons.star,
                              size: 14,
                              color: Colors.green,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${assignment.grade}%',
                              style: const TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ] else ...[
                    if (assignment.submissionsCount != null && assignment.totalStudents != null) ...[
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              LucideIcons.users,
                              size: 14,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${assignment.submissionsCount}/${assignment.totalStudents}',
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.primary,
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusBadge(AssignmentStatus status) {
    final statusData = _getStatusData(status);
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: statusData.color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: statusData.color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            statusData.icon,
            size: 14,
            color: statusData.color,
          ),
          const SizedBox(width: 6),
          Text(
            statusData.label,
            style: TextStyle(
              color: statusData.color,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget? _buildFloatingActionButton(UserRole userRole) {
    if (userRole != UserRole.teacher && userRole != UserRole.admin) {
      return null;
    }

    return FloatingActionButton.extended(
      onPressed: () {
        // Add new assignment functionality
      },
      backgroundColor: Theme.of(context).colorScheme.primary,
      icon: const Icon(LucideIcons.plus, color: Colors.white),
      label: const Text(
        'واجب جديد',
        style: TextStyle(color: Colors.white),
      ),
    ).animate().scale().then().shimmer();
  }

  String _getHeaderTitle(UserRole userRole) {
    switch (userRole) {
      case UserRole.student:
        return 'واجباتي';
      case UserRole.teacher:
        return 'الواجبات المنشورة';
      case UserRole.admin:
        return 'إدارة الواجبات';
    }
  }

  String _getHeaderSubtitle(UserRole userRole) {
    switch (userRole) {
      case UserRole.student:
        return 'تابع واجباتك ومهامك الدراسية';
      case UserRole.teacher:
        return 'إدارة ومتابعة واجبات الطلاب';
      case UserRole.admin:
        return 'مراقبة جميع الواجبات في النظام';
    }
  }

  List<QuickStat> _getQuickStats(UserRole userRole) {
    switch (userRole) {
      case UserRole.student:
        return [
          QuickStat(label: 'معلقة', value: 3, color: Colors.orange),
          QuickStat(label: 'مكتملة', value: 8, color: Colors.green),
          QuickStat(label: 'متأخرة', value: 1, color: Colors.red),
        ];
      case UserRole.teacher:
        return [
          QuickStat(label: 'منشورة', value: 12, color: Colors.blue),
          QuickStat(label: 'مراجعة', value: 25, color: Colors.orange),
          QuickStat(label: 'مكتملة', value: 8, color: Colors.green),
        ];
      case UserRole.admin:
        return [
          QuickStat(label: 'إجمالي', value: 248, color: Colors.blue),
          QuickStat(label: 'نشطة', value: 64, color: Colors.green),
          QuickStat(label: 'مراجعة', value: 18, color: Colors.orange),
        ];
    }
  }

  StatusData _getStatusData(AssignmentStatus status) {
    switch (status) {
      case AssignmentStatus.pending:
        return StatusData('معلق', LucideIcons.clock, Colors.orange);
      case AssignmentStatus.inProgress:
        return StatusData('قيد التنفيذ', LucideIcons.playCircle, Colors.blue);
      case AssignmentStatus.submitted:
        return StatusData('مُسلم', LucideIcons.checkCircle, Colors.green);
      case AssignmentStatus.overdue:
        return StatusData('متأخر', LucideIcons.alertTriangle, Colors.red);
      case AssignmentStatus.published:
        return StatusData('منشور', LucideIcons.send, Colors.blue);
      case AssignmentStatus.graded:
        return StatusData('مُصحح', LucideIcons.star, Colors.purple);
    }
  }

  Color _getDueDateColor(DateTime dueDate) {
    final now = DateTime.now();
    final difference = dueDate.difference(now).inDays;
    
    if (difference < 0) return Colors.red;
    if (difference <= 2) return Colors.orange;
    return Colors.green;
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = date.difference(now).inDays;
    
    if (difference < 0) {
      return 'متأخر بـ ${(-difference)} يوم';
    } else if (difference == 0) {
      return 'اليوم';
    } else if (difference == 1) {
      return 'غداً';
    } else {
      return 'خلال $difference أيام';
    }
  }
}

// Data Models
enum AssignmentStatus { pending, inProgress, submitted, overdue, published, graded }

class Assignment {
  final String title;
  final String subject;
  final DateTime dueDate;
  final AssignmentStatus status;
  final String description;
  final int? grade;
  final DateTime? submissionDate;
  final String teacher;
  final int? submissionsCount;
  final int? totalStudents;

  Assignment({
    required this.title,
    required this.subject,
    required this.dueDate,
    required this.status,
    required this.description,
    this.grade,
    this.submissionDate,
    required this.teacher,
    this.submissionsCount,
    this.totalStudents,
  });
}

class QuickStat {
  final String label;
  final int value;
  final Color color;

  QuickStat({
    required this.label,
    required this.value,
    required this.color,
  });
}

class StatusData {
  final String label;
  final IconData icon;
  final Color color;

  StatusData(this.label, this.icon, this.color);
}

class OverviewCard {
  final String title;
  final String value;
  final String change;
  final IconData icon;
  final Color color;

  OverviewCard({
    required this.title,
    required this.value,
    required this.change,
    required this.icon,
    required this.color,
  });
}