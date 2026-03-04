import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class AIChatScreen extends StatefulWidget {
  final String initialQuestion;

  const AIChatScreen({super.key, required this.initialQuestion});

  @override
  State<AIChatScreen> createState() => _AIChatScreenState();
}

class _AIChatScreenState extends State<AIChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<Map<String, String>> _messages = []; // {role: "user"/"ai", text: ""}

  @override
  void initState() {
    super.initState();
    _messages.add({"role": "user", "text": widget.initialQuestion});
    _getAIResponse(widget.initialQuestion);
  }

  Future<void> _getAIResponse(String prompt) async {
    setState(() {
      _messages.add({"role": "ai", "text": "Typing..."});
      _scrollToBottom();
    });

    try {
      final url = Uri.parse('http://192.168.1.12:5000/api/ai'); // replace with your server IP
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({"prompt": prompt}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        String aiText = data['response'] ?? "No response from AI.";

        setState(() {
          _messages.removeWhere((msg) => msg["text"] == "Typing...");
          _messages.add({"role": "ai", "text": aiText});
          _scrollToBottom();
        });
      } else {
        setState(() {
          _messages.removeWhere((msg) => msg["text"] == "Typing...");
          _messages.add({"role": "ai", "text": "Error: Server returned ${response.statusCode}"});
          _scrollToBottom();
        });
      }
    } catch (e) {
      setState(() {
        _messages.removeWhere((msg) => msg["text"] == "Typing...");
        _messages.add({"role": "ai", "text": "Error: $e"});
        _scrollToBottom();
      });
    }
  }

  void _sendMessage() {
    final input = _controller.text.trim();
    if (input.isEmpty) return;

    setState(() {
      _messages.add({"role": "user", "text": input});
      _controller.clear();
      _scrollToBottom();
    });

    _getAIResponse(input);
  }

  void _scrollToBottom() {
    // Scroll after a short delay to make sure UI is updated
    WidgetsBinding.instance.addPostFrameCallback((_) {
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
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ask AI"),
        backgroundColor: Colors.blueAccent.shade100,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(12),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                final isUser = message["role"] == "user";

                return Align(
                  alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isUser ? Colors.blueAccent.shade100 : Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      message["text"]?.replaceAll(RegExp(r'\*\*'), '') ?? "",
                      style: TextStyle(
                        color: isUser ? Colors.white : Colors.black87,
                        fontSize: 15,
                      ),
                    ),

                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
            color: Colors.grey.shade100,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: "Type your question...",
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    onSubmitted: (_) => _sendMessage(),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  onPressed: _sendMessage,
                  icon: const Icon(Icons.send, color: Colors.blueAccent),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
