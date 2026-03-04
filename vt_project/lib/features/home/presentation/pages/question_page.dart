import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entity/question_topic.dart';
import '../bloc/question_bloc.dart';


class QuestionsPage extends StatefulWidget {
  const QuestionsPage({super.key});

  @override
  State<QuestionsPage> createState() => _QuestionsPageState();
}

class _QuestionsPageState extends State<QuestionsPage> {
  final TextEditingController _subjectController = TextEditingController();
  final TextEditingController _unitController = TextEditingController();
  String _selectedSubject = 'Compiler Design'; // Default subject
  int _selectedUnit = 1; // Default unit

  @override
  void initState() {
    super.initState();
    _subjectController.text = _selectedSubject;
    _unitController.text = _selectedUnit.toString();
    // Automatically fetch questions on initial load
    BlocProvider.of<QuestionBloc>(context).add(
      GetQuestionsForSubjectAndUnit(subject: _selectedSubject, unit: _selectedUnit),
    );
  }

  @override
  void dispose() {
    _subjectController.dispose();
    _unitController.dispose();
    super.dispose();
  }

  void _fetchQuestions() {
    final subject = _subjectController.text;
    final unit = int.tryParse(_unitController.text);

    if (subject.isNotEmpty && unit != null) {
      setState(() {
        _selectedSubject = subject;
        _selectedUnit = unit;
      });
      BlocProvider.of<QuestionBloc>(context).add(
        GetQuestionsForSubjectAndUnit(subject: _selectedSubject, unit: _selectedUnit),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid subject and unit number')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Compiler Design Questions'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _subjectController,
                    decoration: const InputDecoration(
                      labelText: 'Subject (e.g., Compiler Design)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  width: 80,
                  child: TextField(
                    controller: _unitController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Unit',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _fetchQuestions,
                  child: const Text('Fetch'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: BlocBuilder<QuestionBloc, QuestionState>(
                builder: (context, state) {
                  if (state is QuestionInitial) {
                    return const Center(child: Text('Enter subject and unit to load questions.'));
                  } else if (state is QuestionLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is QuestionLoaded) {
                    return _buildQuestionsList(state.questionTopics);
                  } else if (state is QuestionError) {
                    return Center(child: Text('Error: ${state.message}'));
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuestionsList(List<QuestionTopic> topics) {
    if (topics.isEmpty) {
      return const Center(child: Text('No questions found for the given criteria.'));
    }
    return ListView.builder(
      itemCount: topics.length,
      itemBuilder: (context, index) {
        final topic = topics[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 8.0),
          elevation: 2,
          child: ExpansionTile(
            title: Text(
              'Topic: ${topic.topic} (${topic.count} Questions)',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            children: topic.questions.map((question) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Year: ${question.year} | Exam: ${question.exam} | Q. No: ${question.questionNumber}${question.part}',
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      question.questionText,
                      style: const TextStyle(fontSize: 16),
                    ),
                    const Divider(),
                  ],
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }
}