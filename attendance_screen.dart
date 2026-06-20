import 'package:flutter/material.dart';

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  final List<Map<String, dynamic>> students = [
    {"name": "Rahul Kumar", "present": true},
    {"name": "Priya Sharma", "present": true},
    {"name": "Arun Raj", "present": false},
    {"name": "Meena Devi", "present": true},
    {"name": "Karthik", "present": true},
  ];

  double getAttendancePercentage() {
    int presentCount =
        students.where((student) => student["present"] == true).length;
    return (presentCount / students.length) * 100;
  }

  void markPresent(int index) {
    setState(() {
      students[index]["present"] = true;
    });
  }

  void markAbsent(int index) {
    setState(() {
      students[index]["present"] = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    double percent = getAttendancePercentage();

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FB),

      appBar: AppBar(
        title: const Text("Attendance"),
        centerTitle: true,
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),

      body: Column(
        children: [
          const SizedBox(height: 20),

          // ATTENDANCE SUMMARY CARD
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                const Text(
                  "Today's Attendance",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Text(
                  "${percent.toStringAsFixed(1)}%",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: percent >= 75 ? Colors.green : Colors.red,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 15),

          // STUDENT LIST
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: students.length,
              itemBuilder: (context, index) {
                var student = students[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: student["present"]
                          ? Colors.green
                          : Colors.red,
                      child: Icon(
                        student["present"]
                            ? Icons.check
                            : Icons.close,
                        color: Colors.white,
                      ),
                    ),

                    title: Text(
                      student["name"],
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),

                    subtitle: Text(
                      student["present"] ? "Present" : "Absent",
                      style: TextStyle(
                        color: student["present"]
                            ? Colors.green
                            : Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.check_circle,
                              color: Colors.green),
                          onPressed: () => markPresent(index),
                        ),
                        IconButton(
                          icon: const Icon(Icons.cancel,
                              color: Colors.red),
                          onPressed: () => markAbsent(index),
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