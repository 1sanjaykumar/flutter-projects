import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/topic.dart';
import 'ai_chat_screen.dart';

class QuestionsScreen extends StatelessWidget {
  final Topic topic;

  const QuestionsScreen({super.key, required this.topic});

  void _copyToClipboard(String text, BuildContext context) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Question copied to clipboard!")),
    );
  }

  @override
  Widget build(BuildContext context) {
    final sortedQuestions = topic.questions..sort((a, b) => b.year.compareTo(a.year));

    return Scaffold(
      appBar: AppBar(
        title: Text(topic.name),
        backgroundColor: Colors.grey.shade100,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12.0),
        itemCount: sortedQuestions.length,
        itemBuilder: (context, index) {
          final question = sortedQuestions[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    question.questionText,
                    style: const TextStyle(fontSize: 16, height: 1.4),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text(
                            "Year: ${question.year}",
                            style: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: 13,
                                fontWeight: FontWeight.w500),
                          ),
                          const SizedBox(width: 16),
                          Text(
                            "Exam: ${question.exam}",
                            style: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: 13,
                                fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                      IconButton(
                        tooltip: "Copy question",
                        icon: const Icon(Icons.copy, color: Colors.blueAccent),
                        onPressed: () => _copyToClipboard(question.questionText, context),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AIChatScreen(
                initialQuestion: sortedQuestions.isNotEmpty
                    ? sortedQuestions.first.questionText
                    : "Ask your question...",
              ),
            ),
          );
        },
        label: const Text("Ask AI"),
        icon: const Icon(Icons.smart_toy),
      ),
    );
  }
}
