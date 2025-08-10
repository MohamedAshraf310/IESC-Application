// lib/society_chat_screen.dart

import 'package:flutter/material.dart';
// OLD: import 'package:iesc_app/societies_list_tab.dart'; // Correctly import Society from here
// NEW: Import Society from models
import 'package:iesc_app/models/society.dart';
import 'package:iesc_app/society_info_screen.dart'; // Import for SocietyInfoScreen

// Ensure these constants are defined (or import from a common file like constants.dart)
const Color kPrimaryPink = Color(0xFFFF005C);
const Color kBackgroundColor = Colors.white;
const Color kTextColor = Colors.black;

class SocietyChatScreen extends StatefulWidget {
  final Society society; // The society object for this chat

  const SocietyChatScreen({super.key, required this.society});

  @override
  State<SocietyChatScreen> createState() => _SocietyChatScreenState();
}

class _SocietyChatScreenState extends State<SocietyChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final List<String> _messages = []; // Mock list of messages

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    if (_messageController.text.trim().isNotEmpty) {
      setState(() {
        _messages.add(_messageController.text.trim());
      });
      _messageController.clear();
      print('Sending message: ${_messages.last} to ${widget.society.name}');
    }
  }

  void _attachFile() {
    print('Attachment button pressed for ${widget.society.name}');
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Attach file functionality (Mock)',
          style: TextStyle(color: kBackgroundColor),
        ),
        backgroundColor: Colors.blueGrey,
      ),
    );
  }

  void _navigateToSocietyInfo() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SocietyInfoScreen(society: widget.society),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: AppBar(
        backgroundColor: kBackgroundColor,
        elevation: 0,
        title: GestureDetector(
          onTap: _navigateToSocietyInfo,
          child: Text(
            widget.society.name,
            style: const TextStyle(
              color: kTextColor,
              fontWeight: FontWeight.bold,
              fontSize: 22,
            ),
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: kTextColor),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline, color: kTextColor),
            onPressed: _navigateToSocietyInfo,
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: _messages.isEmpty
                  ? Center(
                      child: Text(
                        'Start your conversation in ${widget.society.name}!',
                        style: TextStyle(
                          fontSize: 18,
                          color: kTextColor.withOpacity(0.6),
                        ),
                        textAlign: TextAlign.center,
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(16.0),
                      itemCount: _messages.length,
                      itemBuilder: (context, index) {
                        return Align(
                          alignment: index % 2 == 0 ? Alignment.centerRight : Alignment.centerLeft,
                          child: Container(
                            margin: const EdgeInsets.symmetric(vertical: 4.0),
                            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
                            decoration: BoxDecoration(
                              color: index % 2 == 0 ? kPrimaryPink.withOpacity(0.8) : kTextColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Text(
                              _messages[index],
                              style: TextStyle(
                                color: index % 2 == 0 ? kBackgroundColor : kTextColor,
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
                  IconButton(
                    icon: const Icon(Icons.attach_file, color: kPrimaryPink),
                    onPressed: _attachFile,
                  ),
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      minLines: 1,
                      maxLines: 5,
                      style: const TextStyle(color: kTextColor),
                      decoration: InputDecoration(
                        hintText: 'Type your message...',
                        hintStyle: TextStyle(color: kTextColor.withOpacity(0.5)),
                        filled: true,
                        fillColor: kBackgroundColor,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25),
                          borderSide: BorderSide(color: kTextColor.withOpacity(0.2), width: 1),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25),
                          borderSide: BorderSide(color: kTextColor.withOpacity(0.2), width: 1),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25),
                          borderSide: const BorderSide(color: kPrimaryPink, width: 2),
                        ),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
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
      ),
    );
  }
}