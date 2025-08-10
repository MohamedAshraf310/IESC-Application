// lib/user_private_chat.dart

import 'package:flutter/material.dart';
import 'package:iesc_app/models/user.dart'; // Import User model
import 'package:iesc_app/user_friend_profile.dart'; // Import the friend's profile page

// --- Constants (consider moving to lib/constants.dart) ---
const Color kPrimaryPink = Color(0xFFFF005C);
const Color kBackgroundColor = Colors.white;
const Color kTextColor = Colors.black;
const Color kChatBubbleColorSender = Color(0xFFE0E0E0); // Light grey for sender
const Color kChatBubbleColorReceiver = kPrimaryPink; // Pink for receiver

class UserPrivateChatPage extends StatefulWidget {
  final User friend; // The user with whom the chat is happening

  const UserPrivateChatPage({super.key, required this.friend});

  @override
  State<UserPrivateChatPage> createState() => _UserPrivateChatPageState();
}

class _UserPrivateChatPageState extends State<UserPrivateChatPage> {
  final TextEditingController _messageController = TextEditingController();
  final List<Map<String, dynamic>> _messages = [
    // Mock messages
    {'text': 'Hey ${'${_dummyUserForHack.fullName.split(' ')[0]}'}! How are you?', 'isSender': false},
    {'text': 'I\'m doing great, ${'${_dummyUserForHack.fullName.split(' ')[0]}'}. Just finished a project.', 'isSender': true},
    {'text': 'That\'s awesome! Which project?', 'isSender': false},
    {'text': 'It was a Flutter app for event management.', 'isSender': true},
    {'text': 'Cool! I\'d love to see it sometime.', 'isSender': false},
  ];

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    if (_messageController.text.trim().isNotEmpty) {
      setState(() {
        _messages.add({'text': _messageController.text.trim(), 'isSender': true});
      });
      _messageController.clear();
      // In a real app, you would send this message to a backend/database
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: AppBar(
        title: GestureDetector( // Make the title area tappable
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => UserFriendProfilePage(friend: widget.friend),
              ),
            );
          },
          child: Text(
            widget.friend.fullName, // Display the friend's full name
            style: const TextStyle(
              color: kTextColor,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        backgroundColor: kBackgroundColor,
        elevation: 0,
        iconTheme: const IconThemeData(color: kTextColor),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: kTextColor),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: GestureDetector( // Make the avatar tappable as well
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => UserFriendProfilePage(friend: widget.friend),
                  ),
                );
              },
              child: CircleAvatar(
                radius: 20,
                backgroundImage: widget.friend.profilePicUrl != null
                    ? NetworkImage(widget.friend.profilePicUrl!)
                    : null,
                // Only set onBackgroundImageError when backgroundImage is not null
                onBackgroundImageError: widget.friend.profilePicUrl != null
                    ? (exception, stackTrace) {
                        debugPrint('Error loading image: $exception');
                      }
                    : null,
                child: widget.friend.profilePicUrl == null
                    ? Icon(Icons.person, size: 25, color: kBackgroundColor)
                    : null,
                backgroundColor: kPrimaryPink.withOpacity(0.7),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                final isSender = message['isSender'] as bool;
                return Align(
                  alignment: isSender ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 4.0),
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
                    decoration: BoxDecoration(
                      color: isSender ? kChatBubbleColorReceiver : kChatBubbleColorSender,
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(12),
                        topRight: const Radius.circular(12),
                        bottomLeft: isSender ? const Radius.circular(12) : const Radius.circular(0),
                        bottomRight: isSender ? const Radius.circular(0) : const Radius.circular(12),
                      ),
                    ),
                    child: Text(
                      message['text'] as String,
                      style: TextStyle(
                        color: isSender ? kBackgroundColor : kTextColor,
                        fontSize: 16,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    decoration: InputDecoration(
                      hintText: 'Type your message...',
                      hintStyle: TextStyle(color: kTextColor.withOpacity(0.5)),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: kTextColor.withOpacity(0.1),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    ),
                    style: const TextStyle(color: kTextColor),
                  ),
                ),
                const SizedBox(width: 10),
                FloatingActionButton(
                  onPressed: _sendMessage,
                  backgroundColor: kPrimaryPink,
                  mini: true,
                  child: const Icon(Icons.send, color: kBackgroundColor),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Dummy user for hack instances (copied from info_page.dart for local use)
final User _dummyUserForHack = User(fullName: 'Dummy User', email: 'dummy@example.com');
