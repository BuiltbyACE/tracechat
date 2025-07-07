import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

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

class MyApp extends StatelessWidget {
  const MyApp({super.key});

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
        fontFamily: 'Roboto',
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
      home: const HomeScreen(),
    );
  }
}

// Dummy data for UI demonstration
final List<ChatModel> dummyChats = [
  ChatModel(
    name: 'Ian Rugi',
    message: 'Hey, how are you doing?',
    time: '10:30 AM',
    avatarUrl: 'https://randomuser.me/api/portraits/men/1.jpg',
    unreadCount: 3,
    isOnline: true,
  ),
  ChatModel(
    name: 'Minakshi Halai',
    message: 'Are we still meeting tomorrow?',
    time: '9:45 AM',
    avatarUrl: 'https://randomuser.me/api/portraits/women/2.jpg',
    unreadCount: 0,
    isOnline: false,
  ),
  ChatModel(
    name: 'Hinnrein Maina',
    message: 'I sent you the files you requested',
    time: 'Yesterday',
    avatarUrl: 'https://randomuser.me/api/portraits/men/3.jpg',
    unreadCount: 0,
    isOnline: false,
  ),
  ChatModel(
    name: 'Nerissa Gacheri',
    message: 'Thanks for your help!',
    time: 'Yesterday',
    avatarUrl: 'https://randomuser.me/api/portraits/women/4.jpg',
    unreadCount: 0,
    isOnline: true,
  ),
  ChatModel(
    name: 'Leon Murimi',
    message: 'Let me know when you are free',
    time: '5/12/25',
    avatarUrl: 'https://randomuser.me/api/portraits/men/5.jpg',
    unreadCount: 0,
    isOnline: false,
  ),
  ChatModel(
    name: 'Telvin Kiongera',
    message: 'Did you see the news today?',
    time: '5/11/25',
    avatarUrl: 'https://randomuser.me/api/portraits/women/6.jpg',
    unreadCount: 2,
    isOnline: true,
  ),
  ChatModel(
    name: 'Family Group',
    message: 'Mom: We are having dinner at 7pm',
    time: '5/10/25',
    avatarUrl: 'https://randomuser.me/api/portraits/women/7.jpg',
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

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chats', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
        ],
      ),
      body: ListView.builder(
        itemCount: dummyChats.length,
        itemBuilder: (context, index) {
          final chat = dummyChats[index];
          return ChatTile(
            name: chat.name,
            message: chat.message,
            time: chat.time,
            avatarUrl: chat.avatarUrl,
            unreadCount: chat.unreadCount,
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
  final VoidCallback onTap;

  const ChatTile({
    super.key,
    required this.name,
    required this.message,
    required this.time,
    required this.avatarUrl,
    this.unreadCount = 0,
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
          backgroundColor: Colors.grey[200],
          backgroundImage: NetworkImage(avatarUrl),
        ),
      ),
      title: Text(
        name,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: Text(
        message,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Column(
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
          const SizedBox(height: 4),
          if (unreadCount > 0)
            Container(
              padding: const EdgeInsets.all(6),
              decoration: const BoxDecoration(
                color: Color(0xFF25D366),
                shape: BoxShape.circle,
              ),
              child: Text(
                unreadCount.toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class ChatScreen extends StatelessWidget {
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
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: Row(
          children: [
            Hero(
              tag: 'avatar-$name',
              child: CircleAvatar(
                radius: 20,
                backgroundColor: Colors.grey[200],
                backgroundImage: NetworkImage(avatarUrl),
              ),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                Text(
                  isOnline ? 'Online' : 'Last seen today at 12:30 PM',
                  style: const TextStyle(fontSize: 12),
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
                return ChatBubble(
                  message: message.text,
                  time: message.time,
                  isMe: message.isMe,
                );
              },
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
          borderRadius: BorderRadius.circular(12),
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

class ChatInputField extends StatelessWidget {
  ChatInputField({super.key});

  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      color: Colors.white,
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
                color: Colors.grey[200],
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
            icon: const Icon(Icons.mic, color: Color(0xFF128C7E)),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}
