import 'package:flutter/material.dart';


void main() => runApp(const MaterialApp(
  debugShowCheckedModeBanner: false,
  home: ChatScreen(),
));
class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      appBar: const ChatAppBar(),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          color: Color(0xFF1A1A1A),
          image: DecorationImage(
            image: AssetImage('assets/images/background_pattern.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: ListView.builder(
          itemCount: messages.length,
          itemBuilder: (context, i) => MessageBubble(message: messages[i]),
        )),bottomNavigationBar: const ChatBottomBar(),
     );
  }
}
class ChatAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ChatAppBar ({super.key});
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
  @override
  Widget build(BuildContext context) {
    return  AppBar(
      backgroundColor: const Color(0xFF1B8A4B),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
      titleSpacing: 0,
      leading: const Icon(Icons.arrow_back_ios_new, size: 20),
      title: const Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundImage: AssetImage('assets/images/icon background.jpg'),
          ),
          SizedBox(width: 10),
          Text(
            'John Safwat',
            style: TextStyle(fontSize: 18
                , fontWeight: FontWeight.bold),
          ),
        ],
      ),
      actions: const [
        Icon(Icons.phone_outlined),
        SizedBox(width: 16),
        Icon(Icons.videocam_outlined),
        SizedBox(width: 16),
        Icon(Icons.more_vert),
        SizedBox(width: 15),
      ],
    );
  }
}
class Message {
  final String text;
  final bool isMe;
  final String? image;

  Message({required this.text, required this.isMe, this.image});
}

final List<Message> messages = [
  Message(text: 'Hello !', isMe: false),
  Message(text: 'Hello !', isMe: true),
  Message(
    text: 'Hey! Have you ever thought about how random moments can sometimes turn into the best memories?',
    isMe: false,
  ),
  Message(
    text: 'what a Great Content Tp learn Flutter',
    isMe: false,
    image: 'assets/images/chat_image.jpg',
  ),
  Message(text: 'what a Great Content Tp learn Flutter', isMe: true),
];

class MessageBubble extends StatelessWidget{
  final Message message;
  const MessageBubble({ super.key,required this.message});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: message.isMe ? Alignment.centerRight:Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.70,
        ),
        child: Container(
          margin: const EdgeInsets.all(8),
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: message.isMe ? const Color(0xFF2A3942) : const Color(0xFF1B8A4B),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(message.text, style: const TextStyle(color: Colors.white)),
              if (message.image != null) ...[
                const SizedBox(height: 5),
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(message.image!),
                ),
              ],
            ],
          ),
          ),
      ),
    );
  }
}
class ChatBottomBar extends StatelessWidget {
  const ChatBottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
        color: Colors.transparent,
        child: SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: 'Type a Message ...',
                  hintStyle: const TextStyle(color: Colors.white),
                  prefixIcon: const Icon(Icons.camera_alt_outlined,
                      color: Colors.white),
                  suffixIcon: const Icon(Icons.send_outlined,
                      color: Colors.white),
                  contentPadding: const EdgeInsets.symmetric(vertical: 8),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: const BorderSide(color: Colors.green),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: const BorderSide(color: Colors.green),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            const CircleAvatar(
              radius: 24,
              backgroundColor: Colors.green,
              child: Icon(Icons.mic, color: Colors.white),
            ),
          ],
        ),
      ),
        ),
    );
  }
}