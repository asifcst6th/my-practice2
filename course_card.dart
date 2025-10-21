import 'package:flutter/material.dart';

class CourseCard extends StatelessWidget {
  final Map<String, String> course;
  const CourseCard({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 5,
      clipBehavior: Clip.hardEdge,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Course banner image
          Image.asset(
            course['image']!,
            height: 120,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          // Text content
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  course['batch']!,
                  style: const TextStyle(
                    color: Colors.blueGrey,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  course['title']!,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(children: [
                      const Icon(Icons.access_time, size: 14),
                      const SizedBox(width: 3),
                      Text(course['hours']!, style: const TextStyle(fontSize: 11)),
                    ]),
                    Row(children: [
                      const Icon(Icons.calendar_month, size: 14),
                      const SizedBox(width: 3),
                      Text(course['days']!, style: const TextStyle(fontSize: 11)),
                    ]),
                  ],
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {},
                    child: const Text('বিস্তারিত দেখুন'),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
