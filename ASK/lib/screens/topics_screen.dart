// lib/screens/topics_screen.dart

import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/topic.dart';
import '../services/api_service.dart';
import 'questions_screen.dart';

class TopicsScreen extends StatefulWidget {
  const TopicsScreen({super.key});

  @override
  State<TopicsScreen> createState() => _TopicsScreenState();
}

class _TopicsScreenState extends State<TopicsScreen> {
  final ApiService _apiService = ApiService();
  Future<List<Topic>>? _topicsFuture;

  String? _selectedBranch = branches.first;
  int? _selectedSemester;
  String? _selectedSubject;

  List<String> _availableSubjects = [];

  void _fetchTopics() {
    if (_selectedSubject != null) {
      setState(() {
        _topicsFuture = _apiService.fetchTopicsBySubject(_selectedSubject!);
      });
    } else {
      setState(() => _topicsFuture = null);
    }
  }

  void _clearFilters() {
    setState(() {
      _selectedSemester = null;
      _selectedSubject = null;
      _availableSubjects = [];
      _topicsFuture = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Question Finder")),
      body: Column(
        children: [
          // Filters Section
          SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
            child: _buildFilterSection(),
          ),
          const Divider(height: 1, thickness: 1),
          // Results Section
          _buildResultsSection(),
        ],
      ),
    );
  }

  Widget _buildFilterSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Filters",
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            TextButton(
              onPressed: _clearFilters,
              child: const Text('Clear All'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        // Branch Dropdown
        DropdownButtonFormField<String>(
          value: _selectedBranch,
          items: branches
              .map((item) => DropdownMenuItem<String>(
            value: item,
            child: Text(item, overflow: TextOverflow.ellipsis),
          ))
              .toList(),
          onChanged: null,
          decoration: const InputDecoration(labelText: 'Branch'),
        ),
        const SizedBox(height: 16),
        // Semester Dropdown
        _semesterDropdown(),
        const SizedBox(height: 16),
        // Subject Dropdown
        DropdownButtonFormField<String>(
          value: _selectedSubject,
          items: _availableSubjects
              .map((item) => DropdownMenuItem<String>(
            value: item,
            child: Text(item, overflow: TextOverflow.ellipsis),
          ))
              .toList(),
          onChanged: _selectedSemester == null
              ? null
              : (newValue) {
            setState(() {
              _selectedSubject = newValue;
            });
            _fetchTopics();
          },
          decoration: const InputDecoration(
              labelText: 'Subject', hintText: 'Select Subject'),
          isExpanded: true,
        ),
      ],
    );
  }

  Widget _semesterDropdown() {
    return DropdownButtonFormField<int>(
      value: _selectedSemester,
      items: semesters
          .map((item) => DropdownMenuItem<int>(
        value: item,
        child: Text(item.toString()),
      ))
          .toList(),
      onChanged: (newValue) {
        setState(() {
          _selectedSemester = newValue;
          _selectedSubject = null;
          _availableSubjects = semesterSubjects[newValue] ?? [];
          _fetchTopics();
        });
      },
      decoration:
      const InputDecoration(labelText: 'Semester', hintText: 'Select Semester'),
    );
  }

  Widget _buildResultsSection() {
    return Expanded(
      child: FutureBuilder<List<Topic>>(
        future: _topicsFuture,
        builder: (context, snapshot) {
          if (_topicsFuture == null) {
            return const Center(
                child: Text("Please select a subject to see results."));
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
                child: Text(
                    "Error fetching data. Please check your connection and server."));
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No topics found for this subject."));
          }

          final topics = snapshot.data!;
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: topics.length,
            itemBuilder: (context, index) {
              final topic = topics[index];
              return Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor:
                    Theme.of(context).colorScheme.primary.withOpacity(0.1),
                    foregroundColor: Theme.of(context).colorScheme.primary,
                    child: Text(
                      topic.count.toString(),
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  title: Text(
                    topic.name,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => QuestionsScreen(topic: topic)),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
