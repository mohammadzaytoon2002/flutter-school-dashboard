import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../providers/auth_provider.dart';
import '../widgets/glassmorphic_container.dart';
import '../core/app_theme.dart';

class MessagesScreen extends StatefulWidget {
  const MessagesScreen({super.key});

  @override
  State<MessagesScreen> createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen>
    with TickerProviderStateMixin {
  late AnimationController _messageController;
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _messageInputController = TextEditingController();
  
  String _selectedChatId = '';
  String _searchQuery = '';
  
  @override
  void initState() {
    super.initState();
    _messageController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _messageController.forward();
  }

  @override
  void dispose() {
    _messageController.dispose();
    _searchController.dispose();
    _messageInputController.dispose();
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
                // Contacts/Chats List
                Expanded(
                  flex: 1,
                  child: _buildChatsList(authProvider.userRole),
                ),
                
                // Chat Area
                Expanded(
                  flex: 2,
                  child: _selectedChatId.isEmpty
                      ? _buildEmptyState()
                      : _buildChatArea(authProvider.userRole),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildChatsList(UserRole userRole) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: Border(
          left: BorderSide(
            color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
          ),
        ),
      ),
      child: Column(
        children: [
          // Header
          _buildChatsHeader(),
          
          // Search
          _buildSearchBar(),
          
          // Chat List
          Expanded(
            child: _buildChatItems(userRole),
          ),
        ],
      ),
    );
  }

  Widget _buildChatsHeader() {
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
              LucideIcons.messageSquare,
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
                  'الرسائل',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ).animate().fadeIn().slideX(begin: -0.3),
                
                Text(
                  'محادثاتك مع المدرسين والطلاب',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                  ),
                ).animate(delay: 100.ms).fadeIn().slideX(begin: -0.3),
              ],
            ),
          ),
          
          IconButton(
            onPressed: () {
              // Compose new message
            },
            icon: const Icon(LucideIcons.edit),
            style: IconButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.primary.withOpacity(0.1),
            ),
          ).animate(delay: 200.ms).scale().fadeIn(),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: TextField(
        controller: _searchController,
        onChanged: (value) => setState(() => _searchQuery = value),
        decoration: InputDecoration(
          hintText: 'البحث في المحادثات...',
          prefixIcon: const Icon(LucideIcons.search, size: 20),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: Theme.of(context).colorScheme.outline.withOpacity(0.3),
            ),
          ),
          filled: true,
          fillColor: Theme.of(context).colorScheme.surface,
        ),
      ).animate(delay: 200.ms).fadeIn().slideY(begin: -0.3),
    );
  }

  Widget _buildChatItems(UserRole userRole) {
    final chats = _getChatsForRole(userRole);
    
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: chats.length,
      itemBuilder: (context, index) {
        final chat = chats[index];
        final isSelected = _selectedChatId == chat.id;
        
        return GestureDetector(
          onTap: () => setState(() => _selectedChatId = chat.id),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isSelected 
                  ? Theme.of(context).colorScheme.primary.withOpacity(0.1)
                  : null,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected 
                    ? Theme.of(context).colorScheme.primary.withOpacity(0.3)
                    : Colors.transparent,
              ),
            ),
            child: Row(
              children: [
                // Avatar
                Stack(
                  children: [
                    CircleAvatar(
                      radius: 24,
                      backgroundColor: chat.avatarColor,
                      backgroundImage: chat.avatar != null 
                          ? NetworkImage(chat.avatar!) 
                          : null,
                      child: chat.avatar == null 
                          ? Text(
                              chat.name.isNotEmpty ? chat.name[0] : 'U',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            )
                          : null,
                    ),
                    
                    if (chat.isOnline)
                      Positioned(
                        bottom: 0,
                        left: 0,
                        child: Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            color: Colors.green,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.white,
                              width: 2,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                
                const SizedBox(width: 12),
                
                // Chat Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              chat.name,
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: isSelected 
                                    ? Theme.of(context).colorScheme.primary
                                    : null,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          
                          Text(
                            chat.lastMessageTime,
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                            ),
                          ),
                        ],
                      ),
                      
                      const SizedBox(height: 4),
                      
                      Row(
                        children: [
                          if (chat.lastMessageSender == 'أنت')
                            Icon(
                              chat.lastMessageSent ? LucideIcons.check : LucideIcons.clock,
                              size: 14,
                              color: chat.lastMessageSent 
                                  ? Colors.green 
                                  : Colors.orange,
                            ),
                          
                          if (chat.lastMessageSender == 'أنت')
                            const SizedBox(width: 4),
                          
                          Expanded(
                            child: Text(
                              '${chat.lastMessageSender}: ${chat.lastMessage}',
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          
                          if (chat.unreadCount > 0)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: Theme.of(context).colorScheme.primary,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                chat.unreadCount.toString(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ).animate(delay: Duration(milliseconds: 300 + index * 50))
         .slideX(begin: -0.3)
         .fadeIn();
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: AppTheme.primaryGradient,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              LucideIcons.messageSquare,
              size: 64,
              color: Colors.white,
            ),
          ).animate().scale().then().shimmer(),
          
          const SizedBox(height: 24),
          
          Text(
            'اختر محادثة للبدء',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ).animate(delay: 200.ms).fadeIn().slideY(begin: 0.3),
          
          const SizedBox(height: 8),
          
          Text(
            'تواصل مع المدرسين والطلاب',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
            ),
          ).animate(delay: 300.ms).fadeIn().slideY(begin: 0.3),
        ],
      ),
    );
  }

  Widget _buildChatArea(UserRole userRole) {
    final selectedChat = _getSelectedChat();
    if (selectedChat == null) return _buildEmptyState();

    return Column(
      children: [
        // Chat Header
        _buildChatHeader(selectedChat),
        
        // Messages
        Expanded(
          child: _buildMessages(selectedChat),
        ),
        
        // Message Input
        _buildMessageInput(),
      ],
    );
  }

  Widget _buildChatHeader(ChatItem selectedChat) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: Border(
          bottom: BorderSide(
            color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
          ),
        ),
      ),
      child: Row(
        children: [
          // Avatar
          Stack(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: selectedChat.avatarColor,
                backgroundImage: selectedChat.avatar != null 
                    ? NetworkImage(selectedChat.avatar!) 
                    : null,
                child: selectedChat.avatar == null 
                    ? Text(
                        selectedChat.name.isNotEmpty ? selectedChat.name[0] : 'U',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      )
                    : null,
              ),
              
              if (selectedChat.isOnline)
                Positioned(
                  bottom: 0,
                  left: 0,
                  child: Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white,
                        width: 2,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          
          const SizedBox(width: 16),
          
          // Chat Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  selectedChat.name,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                
                Text(
                  selectedChat.isOnline ? 'متصل الآن' : 'آخر ظهور ${selectedChat.lastSeen}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: selectedChat.isOnline 
                        ? Colors.green 
                        : Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                  ),
                ),
              ],
            ),
          ),
          
          // Actions
          Row(
            children: [
              IconButton(
                onPressed: () {
                  // Call functionality
                },
                icon: const Icon(LucideIcons.phone),
              ),
              
              IconButton(
                onPressed: () {
                  // Video call functionality
                },
                icon: const Icon(LucideIcons.video),
              ),
              
              IconButton(
                onPressed: () {
                  // More options
                },
                icon: const Icon(LucideIcons.moreVertical),
              ),
            ],
          ),
        ],
      ),
    ).animate(delay: 300.ms).slideY(begin: -0.3).fadeIn();
  }

  Widget _buildMessages(ChatItem selectedChat) {
    final messages = _getMessagesForChat(selectedChat.id);
    
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Theme.of(context).colorScheme.surface,
            Theme.of(context).colorScheme.background,
          ],
        ),
      ),
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        reverse: true,
        itemCount: messages.length,
        itemBuilder: (context, index) {
          final message = messages[messages.length - 1 - index];
          final isMe = message.senderId == 'me';
          
          return _buildMessageBubble(message, isMe).animate(
            delay: Duration(milliseconds: 400 + index * 50)
          ).slideY(begin: 0.3).fadeIn();
        },
      ),
    );
  }

  Widget _buildMessageBubble(Message message, bool isMe) {
    return Align(
      alignment: isMe ? Alignment.centerLeft : Alignment.centerRight,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.7,
        ),
        child: Column(
          crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                gradient: isMe ? AppTheme.primaryGradient : null,
                color: !isMe ? Theme.of(context).colorScheme.surface : null,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(16),
                  topRight: const Radius.circular(16),
                  bottomLeft: Radius.circular(isMe ? 16 : 4),
                  bottomRight: Radius.circular(isMe ? 4 : 16),
                ),
                boxShadow: AppTheme.softShadow,
              ),
              child: Text(
                message.content,
                style: TextStyle(
                  color: isMe ? Colors.white : Theme.of(context).colorScheme.onSurface,
                  fontSize: 14,
                ),
              ),
            ),
            
            const SizedBox(height: 4),
            
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  message.time,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
                    fontSize: 12,
                  ),
                ),
                
                if (isMe) ...[
                  const SizedBox(width: 4),
                  Icon(
                    message.isRead ? LucideIcons.checkCheck : LucideIcons.check,
                    size: 14,
                    color: message.isRead ? Colors.green : Colors.grey,
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageInput() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: Border(
          top: BorderSide(
            color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
          ),
        ),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () {
              // Attach file
            },
            icon: const Icon(LucideIcons.paperclip),
            style: IconButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.primary.withOpacity(0.1),
            ),
          ),
          
          const SizedBox(width: 12),
          
          Expanded(
            child: TextField(
              controller: _messageInputController,
              decoration: InputDecoration(
                hintText: 'اكتب رسالتك...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Theme.of(context).colorScheme.background,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
              ),
              maxLines: null,
            ),
          ),
          
          const SizedBox(width: 12),
          
          Container(
            decoration: BoxDecoration(
              gradient: AppTheme.primaryGradient,
              shape: BoxShape.circle,
              boxShadow: AppTheme.softShadow,
            ),
            child: IconButton(
              onPressed: () {
                if (_messageInputController.text.isNotEmpty) {
                  // Send message
                  _messageInputController.clear();
                }
              },
              icon: const Icon(
                LucideIcons.send,
                color: Colors.white,
              ),
            ),
          ).animate().scale().then().shimmer(delay: 1.seconds),
        ],
      ),
    ).animate(delay: 500.ms).slideY(begin: 0.3).fadeIn();
  }

  List<ChatItem> _getChatsForRole(UserRole userRole) {
    switch (userRole) {
      case UserRole.student:
        return [
          ChatItem(
            id: '1',
            name: 'د. أحمد محمد - رياضيات',
            lastMessage: 'تم رفع النتائج',
            lastMessageTime: '10:30 ص',
            lastMessageSender: 'د. أحمد',
            unreadCount: 2,
            isOnline: true,
            avatarColor: Colors.blue,
            lastSeen: '',
            lastMessageSent: false,
          ),
          ChatItem(
            id: '2',
            name: 'أ. فاطمة الزهراء - فيزياء',
            lastMessage: 'موعد الامتحان غداً',
            lastMessageTime: '09:15 ص',
            lastMessageSender: 'أ. فاطمة',
            unreadCount: 1,
            isOnline: false,
            avatarColor: Colors.green,
            lastSeen: 'منذ ساعة',
            lastMessageSent: false,
          ),
          ChatItem(
            id: '3',
            name: 'مجموعة مشروع التخرج',
            lastMessage: 'أنت: تمام، سأرسل التقرير',
            lastMessageTime: 'أمس',
            lastMessageSender: 'أنت',
            unreadCount: 0,
            isOnline: false,
            avatarColor: Colors.purple,
            lastSeen: '',
            lastMessageSent: true,
          ),
        ];
      case UserRole.teacher:
        return [
          ChatItem(
            id: '4',
            name: 'محمد علي - طالب',
            lastMessage: 'استفسار عن الواجب',
            lastMessageTime: '11:20 ص',
            lastMessageSender: 'محمد',
            unreadCount: 1,
            isOnline: true,
            avatarColor: Colors.orange,
            lastSeen: '',
            lastMessageSent: false,
          ),
          ChatItem(
            id: '5',
            name: 'مجموعة الصف الثالث أ',
            lastMessage: 'أنت: تم تأجيل الامتحان',
            lastMessageTime: 'أمس',
            lastMessageSender: 'أنت',
            unreadCount: 0,
            isOnline: false,
            avatarColor: Colors.teal,
            lastSeen: '',
            lastMessageSent: true,
          ),
        ];
      case UserRole.admin:
        return [
          ChatItem(
            id: '6',
            name: 'د. سارة أحمد - رئيس القسم',
            lastMessage: 'تقرير الفصل الدراسي',
            lastMessageTime: '2:30 م',
            lastMessageSender: 'د. سارة',
            unreadCount: 1,
            isOnline: true,
            avatarColor: Colors.indigo,
            lastSeen: '',
            lastMessageSent: false,
          ),
        ];
    }
  }

  ChatItem? _getSelectedChat() {
    final allChats = [
      ..._getChatsForRole(UserRole.student),
      ..._getChatsForRole(UserRole.teacher),
      ..._getChatsForRole(UserRole.admin),
    ];
    
    return allChats.firstWhere(
      (chat) => chat.id == _selectedChatId,
      orElse: () => allChats.first,
    );
  }

  List<Message> _getMessagesForChat(String chatId) {
    return [
      Message(
        id: '1',
        senderId: 'other',
        content: 'السلام عليكم ورحمة الله وبركاته',
        time: '10:00 ص',
        isRead: true,
      ),
      Message(
        id: '2',
        senderId: 'me',
        content: 'وعليكم السلام، كيف حالك؟',
        time: '10:01 ص',
        isRead: true,
      ),
      Message(
        id: '3',
        senderId: 'other',
        content: 'الحمد لله بخير، أردت أن أسأل عن موعد تسليم المشروع',
        time: '10:02 ص',
        isRead: true,
      ),
      Message(
        id: '4',
        senderId: 'me',
        content: 'موعد التسليم يوم الخميس القادم قبل منتصف الليل',
        time: '10:03 ص',
        isRead: false,
      ),
    ];
  }
}

// Data Models
class ChatItem {
  final String id;
  final String name;
  final String lastMessage;
  final String lastMessageTime;
  final String lastMessageSender;
  final int unreadCount;
  final bool isOnline;
  final Color avatarColor;
  final String? avatar;
  final String lastSeen;
  final bool lastMessageSent;

  ChatItem({
    required this.id,
    required this.name,
    required this.lastMessage,
    required this.lastMessageTime,
    required this.lastMessageSender,
    required this.unreadCount,
    required this.isOnline,
    required this.avatarColor,
    this.avatar,
    required this.lastSeen,
    required this.lastMessageSent,
  });
}

class Message {
  final String id;
  final String senderId;
  final String content;
  final String time;
  final bool isRead;

  Message({
    required this.id,
    required this.senderId,
    required this.content,
    required this.time,
    required this.isRead,
  });
}