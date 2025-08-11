import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:calendar_date_picker2/calendar_date_picker2.dart';

import '../providers/auth_provider.dart';
import '../widgets/glassmorphic_container.dart';
import '../core/app_theme.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen>
    with TickerProviderStateMixin {
  late AnimationController _calendarController;
  List<DateTime?> _selectedDates = [DateTime.now()];
  String _currentView = 'month';
  
  @override
  void initState() {
    super.initState();
    _calendarController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _calendarController.forward();
  }

  @override
  void dispose() {
    _calendarController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, child) {
        return Scaffold(
          body: SafeArea(
            child: Row(
              children: [
                // Calendar Section
                Expanded(
                  flex: 2,
                  child: Column(
                    children: [
                      _buildCalendarHeader(),
                      Expanded(
                        child: _buildCalendar(),
                      ),
                    ],
                  ),
                ),
                
                // Events Section
                Expanded(
                  child: _buildEventsPanel(authProvider.userRole),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildCalendarHeader() {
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
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  gradient: AppTheme.primaryGradient,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: AppTheme.softShadow,
                ),
                child: const Icon(
                  LucideIcons.calendar,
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
                      'التقويم الأكاديمي',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ).animate().fadeIn().slideX(begin: -0.3),
                    
                    Text(
                      'تابع مواعيدك وأحداثك الدراسية',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                      ),
                    ).animate(delay: 100.ms).fadeIn().slideX(begin: -0.3),
                  ],
                ),
              ),
              
              // View Toggle
              _buildViewToggle(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildViewToggle() {
    final views = [
      ViewOption('month', 'شهر', LucideIcons.calendar),
      ViewOption('week', 'أسبوع', LucideIcons.calendarDays),
      ViewOption('day', 'يوم', LucideIcons.calendarCheck),
    ];

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
        ),
      ),
      child: Row(
        children: views.map((view) {
          final isSelected = _currentView == view.value;
          
          return GestureDetector(
            onTap: () => setState(() => _currentView = view.value),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? Theme.of(context).colorScheme.primary : null,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(
                    view.icon,
                    size: 16,
                    color: isSelected 
                        ? Colors.white 
                        : Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    view.label,
                    style: TextStyle(
                      color: isSelected 
                          ? Colors.white 
                          : Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    ).animate(delay: 200.ms).scale().fadeIn();
  }

  Widget _buildCalendar() {
    return Container(
      margin: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      child: GlassmorphicContainer(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: CalendarDatePicker2(
            config: CalendarDatePicker2Config(
              calendarType: CalendarDatePicker2Type.single,
              selectedDayHighlightColor: Theme.of(context).colorScheme.primary,
              weekdayLabelTextStyle: TextStyle(
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                fontWeight: FontWeight.w500,
              ),
              controlsTextStyle: TextStyle(
                color: Theme.of(context).colorScheme.onSurface,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
              dayTextStyle: TextStyle(
                color: Theme.of(context).colorScheme.onSurface,
                fontWeight: FontWeight.normal,
              ),
              selectedDayTextStyle: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
              todayTextStyle: TextStyle(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.w600,
              ),
              disabledDayTextStyle: TextStyle(
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.3),
              ),
              dayBorderRadius: BorderRadius.circular(8),
              yearBorderRadius: BorderRadius.circular(8),
            ),
            value: _selectedDates,
            onValueChanged: (dates) => setState(() => _selectedDates = dates),
          ).animate(delay: 300.ms).fadeIn().scale(),
        ),
      ),
    );
  }

  Widget _buildEventsPanel(UserRole userRole) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: Border(
          right: BorderSide(
            color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
          ),
        ),
      ),
      child: Column(
        children: [
          // Events Header
          _buildEventsHeader(),
          
          // Today's Events
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  _buildTodaysEvents(),
                  const SizedBox(height: 24),
                  _buildUpcomingEvents(userRole),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEventsHeader() {
    final selectedDate = _selectedDates.isNotEmpty && _selectedDates.first != null 
        ? _selectedDates.first! 
        : DateTime.now();
    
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
        border: Border(
          bottom: BorderSide(
            color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _formatSelectedDate(selectedDate),
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ).animate().fadeIn().slideX(begin: 0.3),
          
          const SizedBox(height: 8),
          
          Text(
            '${_getEventsCount(selectedDate)} فعالية مجدولة',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
            ),
          ).animate(delay: 100.ms).fadeIn().slideX(begin: 0.3),
        ],
      ),
    );
  }

  Widget _buildTodaysEvents() {
    final todaysEvents = _getTodaysEvents();
    
    return GlassmorphicContainer(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    gradient: AppTheme.successGradient,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    LucideIcons.clock,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  'أحداث اليوم',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 16),
            
            if (todaysEvents.isEmpty)
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Icon(
                        LucideIcons.calendarX,
                        size: 48,
                        color: Theme.of(context).colorScheme.onSurface.withOpacity(0.3),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'لا توجد أحداث اليوم',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else
              ...todaysEvents.asMap().entries.map((entry) {
                final index = entry.key;
                final event = entry.value;
                
                return _buildEventCard(event).animate(
                  delay: Duration(milliseconds: 400 + index * 100)
                ).slideX(begin: 0.3).fadeIn();
              }).toList(),
          ],
        ),
      ),
    ).animate(delay: 300.ms).slideX(begin: 0.3).fadeIn();
  }

  Widget _buildUpcomingEvents(UserRole userRole) {
    final upcomingEvents = _getUpcomingEvents(userRole);
    
    return GlassmorphicContainer(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    gradient: AppTheme.warningGradient,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    LucideIcons.calendar,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  'الأحداث القادمة',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 16),
            
            ...upcomingEvents.asMap().entries.map((entry) {
              final index = entry.key;
              final event = entry.value;
              
              return _buildEventCard(event).animate(
                delay: Duration(milliseconds: 500 + index * 100)
              ).slideX(begin: 0.3).fadeIn();
            }).toList(),
          ],
        ),
      ),
    ).animate(delay: 400.ms).slideX(begin: 0.3).fadeIn();
  }

  Widget _buildEventCard(CalendarEvent event) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: event.color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: event.color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 4,
                height: 40,
                decoration: BoxDecoration(
                  color: event.color,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              
              const SizedBox(width: 12),
              
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      event.title,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          LucideIcons.clock,
                          size: 14,
                          color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          event.time,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                          ),
                        ),
                      ],
                    ),
                    if (event.location.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          Icon(
                            LucideIcons.mapPin,
                            size: 14,
                            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            event.location,
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: event.color.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  event.type,
                  style: TextStyle(
                    color: event.color,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatSelectedDate(DateTime date) {
    const months = [
      'يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو',
      'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر'
    ];
    
    const weekdays = [
      'الاثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت', 'الأحد'
    ];
    
    final month = months[date.month - 1];
    final weekday = weekdays[date.weekday - 1];
    
    return '$weekday، ${date.day} $month ${date.year}';
  }

  int _getEventsCount(DateTime date) {
    // Mock implementation - count events for selected date
    return 3;
  }

  List<CalendarEvent> _getTodaysEvents() {
    return [
      CalendarEvent(
        title: 'محاضرة الرياضيات',
        time: '10:00 - 11:30 ص',
        location: 'قاعة A-101',
        type: 'محاضرة',
        color: Colors.blue,
      ),
      CalendarEvent(
        title: 'امتحان الفيزياء',
        time: '2:00 - 4:00 م',
        location: 'قاعة الامتحانات',
        type: 'امتحان',
        color: Colors.red,
      ),
    ];
  }

  List<CalendarEvent> _getUpcomingEvents(UserRole userRole) {
    switch (userRole) {
      case UserRole.student:
        return [
          CalendarEvent(
            title: 'تسليم مشروع البرمجة',
            time: 'غداً - 11:59 م',
            location: 'عبر النظام',
            type: 'واجب',
            color: Colors.orange,
          ),
          CalendarEvent(
            title: 'اجتماع مشروع التخرج',
            time: 'الخميس - 10:00 ص',
            location: 'مكتب المشرف',
            type: 'اجتماع',
            color: Colors.green,
          ),
        ];
      case UserRole.teacher:
        return [
          CalendarEvent(
            title: 'تصحيح أوراق الامتحان',
            time: 'غداً - 2:00 م',
            location: 'المكتب',
            type: 'مهمة',
            color: Colors.purple,
          ),
          CalendarEvent(
            title: 'اجتماع هيئة التدريس',
            time: 'الأربعاء - 1:00 م',
            location: 'قاعة الاجتماعات',
            type: 'اجتماع',
            color: Colors.blue,
          ),
        ];
      case UserRole.admin:
        return [
          CalendarEvent(
            title: 'مراجعة النظام الأكاديمي',
            time: 'غداً - 9:00 ص',
            location: 'مكتب الإدارة',
            type: 'إدارية',
            color: Colors.indigo,
          ),
          CalendarEvent(
            title: 'اجتماع مجلس الإدارة',
            time: 'الأحد - 10:00 ص',
            location: 'قاعة المجلس',
            type: 'اجتماع',
            color: Colors.red,
          ),
        ];
    }
  }
}

// Data Models
class ViewOption {
  final String value;
  final String label;
  final IconData icon;

  ViewOption(this.value, this.label, this.icon);
}

class CalendarEvent {
  final String title;
  final String time;
  final String location;
  final String type;
  final Color color;

  CalendarEvent({
    required this.title,
    required this.time,
    required this.location,
    required this.type,
    required this.color,
  });
}