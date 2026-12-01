import 'package:flutter/material.dart';

void main() {
  runApp(const SocialChatApp());
}

class SocialChatApp extends StatelessWidget {
  const SocialChatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SocialVibe UI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF6C63FF),
        scaffoldBackgroundColor: const Color(0xFFF5F7FB),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: false,
          titleTextStyle: TextStyle(
            color: Color(0xFF1A1D2E),
            fontSize: 22,
            fontWeight: FontWeight.bold,
            letterSpacing: -0.5,
          ),
        ),
      ),
      home: const MainNavigationScreen(),
    );
  }
}

// ==========================================
// 1. DATA MODELS (Clean Architecture Practice)
// ==========================================
class StoryModel {
  final String userName;
  final String avatarUrl;
  final bool isViewed;

  StoryModel({
    required this.userName,
    required this.avatarUrl,
    this.isViewed = false,
  });
}

class PostModel {
  final String userName;
  final String userHandle;
  final String avatarUrl;
  final String timeAgo;
  final String caption;
  final String postImageUrl;
  int likesCount;
  bool isLiked;
  final List<String> comments;

  PostModel({
    required this.userName,
    required this.userHandle,
    required this.avatarUrl,
    required this.timeAgo,
    required this.caption,
    required this.postImageUrl,
    required this.likesCount,
    this.isLiked = false,
    required this.comments,
  });
}

class ChatThreadModel {
  final String userName;
  final String avatarUrl;
  final String lastMessage;
  final String time;
  final int unreadCount;
  final bool isOnline;

  ChatThreadModel({
    required this.userName,
    required this.avatarUrl,
    required this.lastMessage,
    required this.time,
    this.unreadCount = 0,
    this.isOnline = false,
  });
}

class MessageModel {
  final String text;
  final bool isMe;
  final String timestamp;

  MessageModel({
    required this.text,
    required this.isMe,
    required this.timestamp,
  });
}

// ==========================================
// 2. MAIN NAVIGATION (Bottom Bar)
// ==========================================
class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [const FeedScreen(), const ChatListScreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: NavigationBar(
          selectedIndex: _selectedIndex,
          backgroundColor: Colors.white,
          indicatorColor: const Color(0xFF6C63FF).withOpacity(0.15),
          onDestinationSelected: (index) {
            setState(() => _selectedIndex = index);
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home_rounded, color: Color(0xFF6C63FF)),
              label: 'Feed',
            ),
            NavigationDestination(
              icon: Badge(
                label: Text('2'),
                child: Icon(Icons.chat_bubble_outline),
              ),
              selectedIcon: Icon(
                Icons.chat_bubble_rounded,
                color: Color(0xFF6C63FF),
              ),
              label: 'Messages',
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// 3. FEED & STORIES SCREEN
// ==========================================
class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  final List<StoryModel> _stories = [
    StoryModel(
      userName: 'Your Story',
      avatarUrl: 'https://i.pravatar.cc/150?img=11',
    ),
    StoryModel(
      userName: 'Ayesha',
      avatarUrl: 'https://i.pravatar.cc/150?img=5',
    ),
    StoryModel(
      userName: 'Zainab',
      avatarUrl: 'https://i.pravatar.cc/150?img=9',
    ),
    StoryModel(
      userName: 'Hamza',
      avatarUrl: 'https://i.pravatar.cc/150?img=12',
    ),
    StoryModel(
      userName: 'Sara',
      avatarUrl: 'https://i.pravatar.cc/150?img=20',
      isViewed: true,
    ),
    StoryModel(
      userName: 'Bilal',
      avatarUrl: 'https://i.pravatar.cc/150?img=33',
      isViewed: true,
    ),
  ];

  final List<PostModel> _posts = [
    PostModel(
      userName: 'Ayesha Khan',
      userHandle: '@ayesha_dev',
      avatarUrl: 'https://i.pravatar.cc/150?img=5',
      timeAgo: '15m ago',
      caption:
          'Building smooth UI animations in Flutter! Custom shapes and clean layouts make everything feel alive ✨🚀',
      postImageUrl: 'https://picsum.photos/seed/flutter1/800/500',
      likesCount: 142,
      comments: ['Amazing work!', 'Love the color palette 🔥', 'Keep coding!'],
    ),
    PostModel(
      userName: 'Hamza Tariq',
      userHandle: '@hamza_ui',
      avatarUrl: 'https://i.pravatar.cc/150?img=12',
      timeAgo: '2h ago',
      caption: 'Weekend coffee and mobile architecture brainstorming ☕💻',
      postImageUrl: 'https://picsum.photos/seed/coffee2/800/500',
      likesCount: 89,
      comments: ['Best combo ever!', 'Which state management are you using?'],
    ),
  ];

  void _openCommentsSheet(PostModel post) {
    final TextEditingController commentController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
                left: 16,
                right: 16,
                top: 16,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Comments (${post.comments.length})',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const Divider(),
                  SizedBox(
                    height: 220,
                    child: ListView.builder(
                      itemCount: post.comments.length,
                      itemBuilder: (context, idx) {
                        return ListTile(
                          leading: CircleAvatar(
                            radius: 16,
                            backgroundColor: const Color(
                              0xFF6C63FF,
                            ).withOpacity(0.15),
                            child: const Icon(
                              Icons.person,
                              size: 18,
                              color: Color(0xFF6C63FF),
                            ),
                          ),
                          title: Text(
                            post.comments[idx],
                            style: const TextStyle(fontSize: 14),
                          ),
                        );
                      },
                    ),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: commentController,
                          decoration: InputDecoration(
                            hintText: 'Add a comment...',
                            filled: true,
                            fillColor: const Color(0xFFF5F7FB),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(24),
                              borderSide: BorderSide.none,
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        onPressed: () {
                          if (commentController.text.trim().isNotEmpty) {
                            setState(() {
                              post.comments.add(commentController.text.trim());
                            });
                            setModalState(() {});
                            commentController.clear();
                          }
                        },
                        icon: const Icon(
                          Icons.send_rounded,
                          color: Color(0xFF6C63FF),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SocialVibe'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.notifications_none_rounded,
              color: Color(0xFF1A1D2E),
            ),
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          // Horizontal Stories Row
          SliverToBoxAdapter(
            child: Container(
              height: 112,
              color: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: _stories.length,
                itemBuilder: (context, index) {
                  final story = _stories[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: story.isViewed
                                ? LinearGradient(
                                    colors: [
                                      Colors.grey.shade300,
                                      Colors.grey.shade400,
                                    ],
                                  )
                                : const LinearGradient(
                                    colors: [
                                      Color(0xFF6C63FF),
                                      Color(0xFFFF6584),
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                          ),
                          child: CircleAvatar(
                            radius: 30,
                            backgroundColor: Colors.white,
                            child: CircleAvatar(
                              radius: 27,
                              backgroundImage: NetworkImage(story.avatarUrl),
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          story.userName,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),

          // Feed Posts List
          SliverPadding(
            padding: const EdgeInsets.all(12),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate((context, index) {
                final post = _posts[index];
                return PostCard(
                  post: post,
                  onLikeToggle: () {
                    setState(() {
                      post.isLiked = !post.isLiked;
                      post.likesCount += post.isLiked ? 1 : -1;
                    });
                  },
                  onCommentTap: () => _openCommentsSheet(post),
                );
              }, childCount: _posts.length),
            ),
          ),
        ],
      ),
    );
  }
}

// ==========================================
// 4. ANIMATED POST CARD WIDGET
// ==========================================
class PostCard extends StatelessWidget {
  final PostModel post;
  final VoidCallback onLikeToggle;
  final VoidCallback onCommentTap;

  const PostCard({
    super.key,
    required this.post,
    required this.onLikeToggle,
    required this.onCommentTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Post Header
          ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(post.avatarUrl),
            ),
            title: Text(
              post.userName,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              '${post.userHandle} • ${post.timeAgo}',
              style: const TextStyle(fontSize: 12),
            ),
            trailing: const Icon(Icons.more_horiz_rounded),
          ),

          // Caption
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Text(
              post.caption,
              style: const TextStyle(fontSize: 14, height: 1.4),
            ),
          ),
          const SizedBox(height: 10),

          // Post Image with Double-Tap Like Animation
          GestureDetector(
            onDoubleTap: () {
              if (!post.isLiked) onLikeToggle();
            },
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    post.postImageUrl,
                    height: 220,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),

          // Action Buttons Row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                // Animated Heart Icon
                InkWell(
                  onTap: onLikeToggle,
                  borderRadius: BorderRadius.circular(20),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        AnimatedScale(
                          scale: post.isLiked ? 1.2 : 1.0,
                          duration: const Duration(milliseconds: 200),
                          curve: Curves.easeOutBack,
                          child: Icon(
                            post.isLiked
                                ? Icons.favorite_rounded
                                : Icons.favorite_border_rounded,
                            color: post.isLiked
                                ? const Color(0xFFFF4D6D)
                                : Colors.grey.shade700,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '${post.likesCount}',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 16),

                // Comment Button
                InkWell(
                  onTap: onCommentTap,
                  borderRadius: BorderRadius.circular(20),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        Icon(
                          Icons.mode_comment_outlined,
                          color: Colors.grey.shade700,
                          size: 21,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '${post.comments.length}',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.bookmark_border_rounded,
                    color: Colors.grey.shade700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ==========================================
// 5. CHAT LIST SCREEN
// ==========================================
class ChatListScreen extends StatelessWidget {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<ChatThreadModel> chats = [
      ChatThreadModel(
        userName: 'Ayesha Khan',
        avatarUrl: 'https://i.pravatar.cc/150?img=5',
        lastMessage: 'Did you test the new Flutter animation?',
        time: '10:42 AM',
        unreadCount: 2,
        isOnline: true,
      ),
      ChatThreadModel(
        userName: 'Zainab Ali',
        avatarUrl: 'https://i.pravatar.cc/150?img=9',
        lastMessage: 'Let’s review the UI design tomorrow!',
        time: 'Yesterday',
        isOnline: true,
      ),
      ChatThreadModel(
        userName: 'Hamza Tariq',
        avatarUrl: 'https://i.pravatar.cc/150?img=12',
        lastMessage: 'Thanks for sharing the source code 🙌',
        time: 'Monday',
        isOnline: false,
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Messages')),
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: chats.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          final chat = chats[index];
          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 6,
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ChatDetailScreen(chatUser: chat),
                  ),
                );
              },
              leading: Stack(
                children: [
                  CircleAvatar(
                    radius: 26,
                    backgroundImage: NetworkImage(chat.avatarUrl),
                  ),
                  if (chat.isOnline)
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        width: 14,
                        height: 14,
                        decoration: BoxDecoration(
                          color: const Color(0xFF2EC4B6),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                      ),
                    ),
                ],
              ),
              title: Text(
                chat.userName,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                chat.lastMessage,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: chat.unreadCount > 0
                      ? Colors.black87
                      : Colors.grey.shade600,
                  fontWeight: chat.unreadCount > 0
                      ? FontWeight.w600
                      : FontWeight.normal,
                ),
              ),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    chat.time,
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
                  ),
                  const SizedBox(height: 4),
                  if (chat.unreadCount > 0)
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: const BoxDecoration(
                        color: Color(0xFF6C63FF),
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '${chat.unreadCount}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// ==========================================
// 6. CHAT SCREEN WITH CUSTOM MESSAGE BUBBLES
// ==========================================
class ChatDetailScreen extends StatefulWidget {
  final ChatThreadModel chatUser;

  const ChatDetailScreen({super.key, required this.chatUser});

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  final List<MessageModel> _messages = [
    MessageModel(
      text: 'Hey! How is your Flutter practice going?',
      isMe: false,
      timestamp: '10:30 AM',
    ),
    MessageModel(
      text: 'Going great! Learning custom shapes and animations today.',
      isMe: true,
      timestamp: '10:32 AM',
    ),
    MessageModel(
      text: 'Did you test the new Flutter animation?',
      isMe: false,
      timestamp: '10:42 AM',
    ),
  ];

  void _sendMessage() {
    if (_messageController.text.trim().isEmpty) return;

    setState(() {
      _messages.add(
        MessageModel(
          text: _messageController.text.trim(),
          isMe: true,
          timestamp: 'Just now',
        ),
      );
    });
    _messageController.clear();

    // Smooth auto-scroll to latest message
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundImage: NetworkImage(widget.chatUser.avatarUrl),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.chatUser.userName,
                  style: const TextStyle(fontSize: 16),
                ),
                Text(
                  widget.chatUser.isOnline ? 'Online' : 'Offline',
                  style: TextStyle(
                    fontSize: 12,
                    color: widget.chatUser.isOnline
                        ? const Color(0xFF2EC4B6)
                        : Colors.grey,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          // Messages List
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                return Align(
                  alignment: msg.isMe
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.of(context).size.width * 0.75,
                    ),
                    // Custom Asymmetric Bubble Shape
                    decoration: BoxDecoration(
                      gradient: msg.isMe
                          ? const LinearGradient(
                              colors: [Color(0xFF6C63FF), Color(0xFF8B85FF)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            )
                          : null,
                      color: msg.isMe ? null : Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(20),
                        topRight: const Radius.circular(20),
                        bottomLeft: Radius.circular(msg.isMe ? 20 : 4),
                        bottomRight: Radius.circular(msg.isMe ? 4 : 20),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          msg.text,
                          style: TextStyle(
                            color: msg.isMe
                                ? Colors.white
                                : const Color(0xFF1A1D2E),
                            fontSize: 14,
                            height: 1.35,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          msg.timestamp,
                          style: TextStyle(
                            color: msg.isMe
                                ? Colors.white70
                                : Colors.grey.shade500,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // Message Input Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            color: Colors.white,
            child: SafeArea(
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      onSubmitted: (_) => _sendMessage(),
                      decoration: InputDecoration(
                        hintText: 'Type a message...',
                        filled: true,
                        fillColor: const Color(0xFFF5F7FB),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 10,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: _sendMessage,
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: const BoxDecoration(
                        color: Color(0xFF6C63FF),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.send_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
