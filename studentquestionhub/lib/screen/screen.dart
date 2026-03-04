

// lib/screens/question_list_screen.dart (FloatingActionButton हटा दिया गया है)
import 'package:flutter/material.dart';

import '../model/models.dart';
// import 'package:cloud_firestore/cloud_firestore.dart'; // Firestore अब उपयोग नहीं किया जाएगा
 // अपना मॉडल इंपोर्ट करें

class QuestionListScreen extends StatefulWidget {
  const QuestionListScreen({super.key});

  @override
  State<QuestionListScreen> createState() => _QuestionListScreenState();
}

class _QuestionListScreenState extends State<QuestionListScreen> {
  // final FirebaseFirestore _firestore = FirebaseFirestore.instance; // Firestore इंस्टेंस हटा दिया गया

  String? _selectedSemester;
  String? _selectedBranch;
  String? _selectedYear;
  String? _selectedSubject;

  final List<String> semesters = ["1", "2", "3", "4", "5", "6", "7", "8"];
  final List<String> branches = ["CS", "EE", "ME", "CE"];
  final List<String> years = ["1", "2", "3", "4"];
  final List<String> subjects = ["General Knowledge", "Programming", "Electromagnetism", "Web Development", "Electrical Machines", "Data Structures", "Physics", "Operating Systems", "Computer Networks", "Fluid Mechanics"];

  // स्थानीय डमी प्रश्न डेटा
  final List<Question> _allQuestions = [
    Question(id: 'q1', text: "What is the capital of India?", semester: "1", branch: "CS", year: "1", subject: "General Knowledge", appearanceCount: 15),
    Question(id: 'q2', text: "Explain the concept of OOP.", semester: "3", branch: "CS", year: "2", subject: "Programming", appearanceCount: 25),
    Question(id: 'q3', text: "Derive Maxwell's equations.", semester: "4", branch: "EE", year: "2", subject: "Electromagnetism", appearanceCount: 10),
    Question(id: 'q4', text: "What is React Hooks?", semester: "5", branch: "CS", year: "3", subject: "Web Development", appearanceCount: 30),
    Question(id: 'q5', text: "Describe the working of a transformer.", semester: "4", branch: "EE", year: "2", subject: "Electrical Machines", appearanceCount: 12),
    Question(id: 'q6', text: "Write a program for linked list.", semester: "3", branch: "CS", year: "2", subject: "Data Structures", appearanceCount: 28),
    Question(id: 'q7', text: "What is thermodynamics?", semester: "1", branch: "ME", year: "1", subject: "Physics", appearanceCount: 8),
    Question(id: 'q8', text: "Explain the concept of virtual memory.", semester: "5", branch: "CS", year: "3", subject: "Operating Systems", appearanceCount: 22),
    Question(id: 'q9', text: "What are different types of networks?", semester: "6", branch: "CS", year: "3", subject: "Computer Networks", appearanceCount: 18),
    Question(id: 'q10', text: "Discuss the principles of fluid mechanics.", semester: "4", branch: "ME", year: "2", subject: "Fluid Mechanics", appearanceCount: 14),
    // आप यहां और प्रश्न जोड़ सकते हैं
  ];

  // फ़िल्टर किए गए और सॉर्ट किए गए प्रश्नों की गणना करने के लिए एक getter
  List<Question> get _filteredAndSortedQuestions {
    List<Question> currentQuestions = List.from(_allQuestions); // एक कॉपी बनाएं

    if (_selectedSemester != null) {
      currentQuestions = currentQuestions.where((q) => q.semester == _selectedSemester).toList();
    }
    if (_selectedBranch != null) {
      currentQuestions = currentQuestions.where((q) => q.branch == _selectedBranch).toList();
    }
    if (_selectedYear != null) {
      currentQuestions = currentQuestions.where((q) => q.year == _selectedYear).toList();
    }
    if (_selectedSubject != null) {
      currentQuestions = currentQuestions.where((q) => q.subject == _selectedSubject).toList();
    }

    // appearanceCount द्वारा अवरोही क्रम में सॉर्ट करें
    currentQuestions.sort((a, b) => b.appearanceCount.compareTo(a.appearanceCount));
    return currentQuestions;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Question Hub'),
        elevation: 4,
      ),
      body: Column(
        children: [
          // फ़िल्टरिंग के लिए ड्रॉपडाउन
          Padding(
            padding: const EdgeInsets.all(11),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        decoration: const InputDecoration(labelText: 'Semester', border: OutlineInputBorder()),
                        value: _selectedSemester,
                        items: semesters.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                        onChanged: (value) => setState(() => _selectedSemester = value),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        decoration: const InputDecoration(labelText: 'Branch', border: OutlineInputBorder()),
                        value: _selectedBranch,
                        items: branches.map((b) => DropdownMenuItem(value: b, child: Text(b))).toList(),
                        onChanged: (value) => setState(() => _selectedBranch = value),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        decoration: const InputDecoration(labelText: 'Year', border: OutlineInputBorder()),
                        value: _selectedYear,
                        items: years.map((y) => DropdownMenuItem(value: y, child: Text(y))).toList(),
                        onChanged: (value) => setState(() => _selectedYear = value),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        decoration: const InputDecoration(labelText: 'Subject', border: OutlineInputBorder()),
                        value: _selectedSubject,
                        items: subjects.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                        onChanged: (value) => setState(() => _selectedSubject = value),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // प्रश्नों को प्रदर्शित करें
          Expanded(
            child: _filteredAndSortedQuestions.isEmpty
                ? const Center(child: Text('No questions found for the selected criteria.'))
                : ListView.builder(
              itemCount: _filteredAndSortedQuestions.length,
              itemBuilder: (context, index) {
                final question = _filteredAndSortedQuestions[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  elevation: 2,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          question.text,
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blueGrey),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Appearance Count: ${question.appearanceCount}',
                          style: const TextStyle(fontSize: 14, color: Colors.grey),
                        ),
                        Text(
                          '${question.semester}-${question.branch}-${question.year}-${question.subject}',
                          style: const TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
