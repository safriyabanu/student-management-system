import 'package:flutter/material.dart';

class StudentsScreen extends StatelessWidget {
  const StudentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Students"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          StudentCard(
            name: "Rahul Kumar",
            regNo: "2024CSE001",
            department: "Computer Science",
          ),
          StudentCard(
            name: "Priya Sharma",
            regNo: "2024CSE002",
            department: "Computer Science",
          ),
          StudentCard(
            name: "Arun Raj",
            regNo: "2024ECE003",
            department: "Electronics",
          ),
          StudentCard(
            name: "Meena Devi",
            regNo: "2024IT004",
            department: "Information Technology",
          ),
          StudentCard(
            name: "Karthik",
            regNo: "2024ME005",
            department: "Mechanical Engineering",
          ),
        ],
      ),
    );
  }
}

class StudentCard extends StatelessWidget {
  final String name;
  final String regNo;
  final String department;

  const StudentCard({
    super.key,
    required this.name,
    required this.regNo,
    required this.department,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: Colors.green,
          child: Icon(
            Icons.person,
            color: Colors.white,
          ),
        ),
        title: Text(
          name,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          "$regNo\n$department",
        ),
        isThreeLine: true,
      ),
    );
  }
}