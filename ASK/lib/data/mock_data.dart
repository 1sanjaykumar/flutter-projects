// lib/data/mock_data.dart

// This map links each semester to a list of its subjects.
final Map<int, List<String>> semesterSubjects = {
  1: ['Engineering Physics', 'Engg. Mathematics-I', 'Programming for Problem Solving'],
  2: ['Engineering Chemistry', 'Engg. Mathematics-II', 'Fundamentals of Mechanical Engg.'],
  3: ['Data Structures', 'Discrete Structures', 'Object Oriented Programming'],
  4: ['Operating Systems', 'Database Management Systems', 'Theory of Automata'],
  5: ['Compiler Design', 'Computer Networks', 'Web Technology', 'Machine Learning'],
  6: ['Computer Graphics', 'Artificial Intelligence', 'Data Science'],
  7: ['Cloud Computing', 'Data Mining', 'Distributed Systems'],
  8: ['Quantum Computing', 'Big Data Analytics', 'Project Management'],
};

// Static lists for the other dropdowns
const List<String> branches = ['Computer Science & Engg.'];
final List<int> semesters = List.generate(8, (index) => index + 1); // Creates list [1, 2, ..., 8]
final List<int> units = List.generate(5, (index) => index + 1); // Creates list [1, 2, 3, 4, 5]