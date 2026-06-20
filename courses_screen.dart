import 'package:flutter/material.dart';

class CoursesScreen extends StatelessWidget {
  const CoursesScreen({super.key});

  final List<Map<String, dynamic>> courses = const [
    {
      "title": "Flutter Development",
      "instructor": "John Doe",
      "progress": 0.7,
      "duration": "8 Weeks",
    },
    {
      "title": "Web Development",
      "instructor": "Jane Smith",
      "progress": 0.5,
      "duration": "6 Weeks",
    },
    {
      "title": "Data Structures",
      "instructor": "Alan Turing",
      "progress": 0.8,
      "duration": "10 Weeks",
    },
    {
      "title": "Database Management",
      "instructor": "Mark Lee",
      "progress": 0.3,
      "duration": "5 Weeks",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FB),

      appBar: AppBar(
        title: const Text("Courses"),
        centerTitle: true,
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: courses.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 15,
            crossAxisSpacing: 15,
            childAspectRatio: 0.85,
          ),
          itemBuilder: (context, index) {
            final course = courses[index];

            return InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("${course['title']} selected"),
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    )
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ICON
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.orange.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.menu_book,
                        color: Colors.orange,
                      ),
                    ),

                    const SizedBox(height: 10),

                    // TITLE
                    Text(
                      course["title"],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      "By ${course["instructor"]}",
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),

                    const SizedBox(height: 10),

                    // PROGRESS BAR
                    LinearProgressIndicator(
                      value: course["progress"],
                      backgroundColor: Colors.grey.shade200,
                      color: Colors.orange,
                    ),

                    const SizedBox(height: 10),

                    Text(
                      "Duration: ${course["duration"]}",
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}