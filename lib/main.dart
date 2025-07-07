import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

// Models
class ChatModel {
  final String name;
  final String message;
  final String time;
  final String avatarUrl;
  final int unreadCount;
  final bool isOnline;

  ChatModel({
    required this.name,
    required this.message,
    required this.time,
    required this.avatarUrl,
    this.unreadCount = 0,
    this.isOnline = false,
  });
}

class MessageModel {
  final String text;
  final String time;
  final bool isMe;

  MessageModel({
    required this.text,
    required this.time,
    required this.isMe,
  });
}

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isDarkMode = false;

  void _toggleTheme() {
    setState(() {
      _isDarkMode = !_isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TraceChat',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF128C7E),
          primary: const Color(0xFF128C7E),
          secondary: const Color(0xFF075E54),
        ),
        useMaterial3: true,
        textTheme: GoogleFonts.poppinsTextTheme(),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF075E54),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFF25D366),
          foregroundColor: Colors.white,
        ),
      ),
      darkTheme: ThemeData.dark().copyWith(
        colorScheme: ColorScheme.dark(
          primary: const Color(0xFF128C7E),
          secondary: const Color(0xFF075E54),
          surface: const Color(0xFF121B22),
          background: const Color(0xFF121B22),
        ),
        textTheme: GoogleFonts.poppinsTextTheme(
          ThemeData.dark().textTheme,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1F2C34),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        scaffoldBackgroundColor: const Color(0xFF121B22),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFF25D366),
          foregroundColor: Colors.white,
        ),
      ),
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: HomeScreen(toggleTheme: _toggleTheme),
    );
  }
}

// Dummy data for UI demonstration
final List<ChatModel> dummyChats = [
  ChatModel(
    name: 'Tracey Wangui ',
    message: 'Hello,My Beibby?',
    time: '10:30 AM',
    avatarUrl: 'avatar_placeholder',
    unreadCount: 3,
    isOnline: true,
  ),
  ChatModel(
    name: 'Minakshi Halai',
    message: 'Are we still meeting tomorrow?',
    time: '9:45 AM',
    avatarUrl: 'avatar_placeholder',
    unreadCount: 0,
    isOnline: false,
  ),
  ChatModel(
    name: 'Hinnrein Maina',
    message: 'I sent you the files you requested',
    time: 'Yesterday',
    avatarUrl: 'avatar_placeholder',
    unreadCount: 0,
    isOnline: false,
  ),
  ChatModel(
    name: 'Nerissa Gacheri',
    message: 'Thanks for your help!',
    time: 'Yesterday',
    avatarUrl: 'avatar_placeholder',
    unreadCount: 0,
    isOnline: true,
  ),
  ChatModel(
    name: 'Leon Murimi',
    message: 'Let me know when you are free',
    time: '5/12/25',
    avatarUrl: 'avatar_placeholder',
    unreadCount: 0,
    isOnline: false,
  ),
  ChatModel(
    name: 'Telvin Kiongera',
    message: 'Did you see the news today?',
    time: '5/11/25',
    avatarUrl: 'avatar_placeholder',
    unreadCount: 2,
    isOnline: true,
  ),
  ChatModel(
    name: 'Family Group',
    message: 'Mom: We are having dinner at 7pm',
    time: '5/10/25',
    avatarUrl: 'avatar_placeholder',
    unreadCount: 5,
    isOnline: false,
  ),
];

final List<MessageModel> dummyMessages = [
  MessageModel(
    text: 'Hey there! How are you doing?',
    time: '10:00 AM',
    isMe: false,
  ),
  MessageModel(
    text: 'I\'m good, thanks for asking. How about you?',
    time: '10:05 AM',
    isMe: true,
  ),
  MessageModel(
    text: 'I\'m doing well too. Just finished my project.',
    time: '10:07 AM',
    isMe: false,
  ),
  MessageModel(
    text: 'That\'s great! Would you like to grab coffee sometime this week?',
    time: '10:10 AM',
    isMe: true,
  ),
  MessageModel(
    text: 'Sure, I\'m free on Thursday afternoon. Does that work for you?',
    time: '10:12 AM',
    isMe: false,
  ),
  MessageModel(
    text: 'Thursday works perfectly. Let\'s meet at the usual place around 3 PM.',
    time: '10:15 AM',
    isMe: true,
  ),
  MessageModel(
    text: 'Sounds good! Looking forward to catching up.',
    time: '10:17 AM',
    isMe: false,
  ),
  MessageModel(
    text: 'By the way, did you see the new movie that just came out?',
    time: '10:20 AM',
    isMe: true,
  ),
  MessageModel(
    text: 'Not yet, but I heard it\'s really good. Maybe we can go see it together sometime.',
    time: '10:22 AM',
    isMe: false,
  ),
  MessageModel(
    text: 'That would be fun! We can discuss it when we meet.',
    time: '10:25 AM',
    isMe: true,
  ),
];

class HomeScreen extends StatefulWidget {
  final VoidCallback toggleTheme;
  
  const HomeScreen({super.key, required this.toggleTheme});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<RefreshIndicatorState> _refreshIndicatorKey = GlobalKey<RefreshIndicatorState>();
  
  Future<void> _onRefresh() async {
    // Simulate network request
    await Future.delayed(const Duration(seconds: 2));
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chats', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          IconButton(icon: const Icon(Icons.brightness_4), onPressed: widget.toggleTheme),
          IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
        ],
      ),
      body: RefreshIndicator(
        key: _refreshIndicatorKey,
        onRefresh: _onRefresh,
        child: ListView.builder(
          itemCount: dummyChats.length,
          itemBuilder: (context, index) {
            final chat = dummyChats[index];
            return ChatTile(
              name: chat.name,
              message: chat.message,
              time: chat.time,
              avatarUrl: chat.avatarUrl,
              unreadCount: chat.unreadCount,
              isTyping: index == 0, // Show typing indicator for the first chat
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ChatScreen(
                    name: chat.name,
                    avatarUrl: chat.avatarUrl,
                    isOnline: chat.isOnline,
                  ),
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.chat),
      ),
    );
  }
}

class ChatTile extends StatelessWidget {
  final String name;
  final String message;
  final String time;
  final String avatarUrl;
  final int unreadCount;
  final bool isTyping;
  final VoidCallback onTap;

  const ChatTile({
    super.key,
    required this.name,
    required this.message,
    required this.time,
    required this.avatarUrl,
    this.unreadCount = 0,
    this.isTyping = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Hero(
        tag: 'avatar-$name',
        child: CircleAvatar(
          radius: 24,
          backgroundColor: _getAvatarColor(name),
          child: Text(
            _getInitials(name),
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
      ),
      title: Text(
        name,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: isTyping
          ? Row(
              children: [
                Text(
                  'typing',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(width: 4),
                _buildTypingIndicator(),
              ],
            )
          : Text(
              message,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
      trailing: SizedBox(
        width: 70,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              time,
              style: TextStyle(
                fontSize: 12,
                color: unreadCount > 0 ? const Color(0xFF25D366) : Colors.grey,
              ),
            ),
            if (unreadCount > 0) ...[  
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Color(0xFF25D366),
                  shape: BoxShape.circle,
                ),
                constraints: const BoxConstraints(minWidth: 20, minHeight: 20),
                child: Center(
                  child: Text(
                    unreadCount.toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
  
  Widget _buildTypingIndicator() {
    return SizedBox(
      width: 30,
      child: Row(
        children: [
          _buildDot(0),
          _buildDot(1),
          _buildDot(2),
        ],
      ),
    );
  }
  
  Widget _buildDot(int index) {
    return Expanded(
      child: AnimatedBuilder(
        animation: AlwaysStoppedAnimation(0), // Placeholder for actual animation
        builder: (context, child) {
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 1),
            height: 4,
            width: 4,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
              shape: BoxShape.circle,
            ),
          );
        },
      ),
    );
  }
  
  // Helper method to get initials from name
  String _getInitials(String name) {
    List<String> nameParts = name.split(' ');
    String initials = '';
    if (nameParts.isNotEmpty) {
      initials += nameParts[0][0];
      if (nameParts.length > 1) {
        initials += nameParts[1][0];
      }
    }
    return initials.toUpperCase();
  }
  
  // Helper method to get avatar color based on name
  Color _getAvatarColor(String name) {
    // Generate a consistent color based on the name
    final int hashCode = name.hashCode;
    final List<Color> colors = [
      Colors.teal,
      Colors.green,
      Colors.blue,
      Colors.indigo,
      Colors.red,
      Colors.orange,
      Colors.deepPurple,
    ];
    return colors[hashCode.abs() % colors.length];
  }
}

class ChatScreen extends StatefulWidget {
  final String name;
  final String avatarUrl;
  final bool isOnline;

  const ChatScreen({
    super.key,
    required this.name,
    required this.avatarUrl,
    this.isOnline = false,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  MessageModel? _replyingTo;
  bool _isTyping = false;
  
  // Helper method to get initials from name
  String _getInitials(String name) {
    List<String> nameParts = name.split(' ');
    String initials = '';
    if (nameParts.isNotEmpty) {
      initials += nameParts[0][0];
      if (nameParts.length > 1) {
        initials += nameParts[1][0];
      }
    }
    return initials.toUpperCase();
  }
  
  // Helper method to get avatar color based on name
  Color _getAvatarColor(String name) {
    // Generate a consistent color based on the name
    final int hashCode = name.hashCode;
    final List<Color> colors = [
      Colors.teal,
      Colors.green,
      Colors.blue,
      Colors.indigo,
      Colors.red,
      Colors.orange,
      Colors.deepPurple,
    ];
    return colors[hashCode.abs() % colors.length];
  }
  
  @override
  void initState() {
    super.initState();
    // Simulate typing indicator after 2 seconds
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _isTyping = true;
        });
        
        // Hide typing indicator after 3 seconds
        Future.delayed(const Duration(seconds: 3), () {
          if (mounted) {
            setState(() {
              _isTyping = false;
            });
          }
        });
      }
    });
  }
  
  void _setReplyingTo(MessageModel message) {
    setState(() {
      _replyingTo = message;
    });
  }
  
  void _cancelReply() {
    setState(() {
      _replyingTo = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: Row(
          children: [
            Hero(
              tag: 'avatar-${widget.name}',
              child: CircleAvatar(
                radius: 20,
                backgroundColor: _getAvatarColor(widget.name),
                child: Text(
                  _getInitials(widget.name),
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                Text(
                  _isTyping 
                      ? 'typing...' 
                      : (widget.isOnline ? 'Online' : 'Last seen today at 12:30 PM'),
                  style: TextStyle(
                    fontSize: 12,
                    fontStyle: _isTyping ? FontStyle.italic : FontStyle.normal,
                    color: _isTyping ? Theme.of(context).colorScheme.primary : null,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(icon: const Icon(Icons.videocam), onPressed: () {}),
          IconButton(icon: const Icon(Icons.call), onPressed: () {}),
          IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: dummyMessages.length,
              itemBuilder: (context, index) {
                final message = dummyMessages[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Dismissible(
                    key: Key('message-$index'),
                    direction: DismissDirection.startToEnd,
                    background: Container(
                      color: Colors.blue.withOpacity(0.2),
                      alignment: Alignment.centerLeft,
                      padding: const EdgeInsets.only(left: 16),
                      child: const Icon(Icons.reply, color: Colors.blue),
                    ),
                    confirmDismiss: (direction) async {
                      _setReplyingTo(message);
                      return false;
                    },
                    child: ChatBubble(
                      message: message.text,
                      time: message.time,
                      isMe: message.isMe,
                    ),
                  ),
                );
              },
            ),
          ),
          if (_replyingTo != null)
            Container(
              padding: const EdgeInsets.all(8),
              color: Colors.grey.withOpacity(0.1),
              child: Row(
                children: [
                  const Icon(Icons.reply, size: 16, color: Colors.blue),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          _replyingTo!.isMe ? 'You' : widget.name,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                        ),
                        Text(
                          _replyingTo!.text,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, size: 16),
                    onPressed: _cancelReply,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                ],
              ),
            ),
          ChatInputField(),
        ],
      ),
    );
  }
}

class ChatBubble extends StatelessWidget {
  final String message;
  final String time;
  final bool isMe;

  const ChatBubble({
    super.key,
    required this.message,
    required this.time,
    required this.isMe,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isMe ? const Color(0xFFDCF8C6) : Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(12),
            topRight: const Radius.circular(12),
            bottomLeft: Radius.circular(isMe ? 12 : 0),
            bottomRight: Radius.circular(isMe ? 0 : 12),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 2,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(message),
            const SizedBox(height: 4),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  time,
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey[600],
                  ),
                ),
                if (isMe) ...[  
                  const SizedBox(width: 4),
                  Icon(
                    Icons.done_all,
                    size: 14,
                    color: Colors.blue[700],
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ChatInputField extends StatefulWidget {
  const ChatInputField({super.key});

  @override
  State<ChatInputField> createState() => _ChatInputFieldState();
}

class _ChatInputFieldState extends State<ChatInputField> {
  final TextEditingController _controller = TextEditingController();
  bool _isComposing = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    _controller.removeListener(_onTextChanged);
    _controller.dispose();
    super.dispose();
  }

  void _onTextChanged() {
    setState(() {
      _isComposing = _controller.text.isNotEmpty;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.emoji_emotions_outlined, color: Colors.grey),
            onPressed: () {},
          ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Theme.of(context).brightness == Brightness.light
                    ? Colors.grey[200]
                    : Colors.grey[800],
                borderRadius: BorderRadius.circular(24),
              ),
              child: TextField(
                controller: _controller,
                decoration: const InputDecoration(
                  hintText: 'Type a message...',
                  border: InputBorder.none,
                ),
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.attach_file, color: Colors.grey),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(
              _isComposing ? Icons.send : Icons.mic,
              color: const Color(0xFF128C7E),
            ),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}
