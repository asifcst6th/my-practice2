import 'package:flutter/material.dart';
    import 'course_card.dart';

    class CourseGridPage extends StatelessWidget {
    const CourseGridPage({super.key});

    @override
    Widget build(BuildContext context) {
    final courses = [
    {
    'title': 'Full Stack Web Development with JavaScript (MERN)',
    'image': Image.asset('assets/images/js.png'),
    'batch': 'Batch 11',
    'hours': '৩ ঘন্টা বাকি',
    'days': '৬ দিন বাকি',
    }
    ,
    {
    'title': 'Full Stack Web Development with Python, Django & React',
    'image': Image.asset('assets/images/python.png'),
    'batch': 'Batch 6',
    'hours': '৮৩ ঘন্টা বাকি',
    'days': '৪০ দিন বাকি',
    },
    {
    'title': 'Full Stack Web Development with ASP.Net Core',
    'image': Image.asset('assets/images/sqa.png'),
    'batch': 'Batch 7',
    'hours': '৭৫ ঘন্টা বাকি',
    'days': '৩৬ দিন বাকি',
    },
    {
    'title': 'SQA: Manual & Automated Testing',
    'image': Image.asset('assets/images/web.png'),
    'batch': 'Batch 13',
    'hours': '৫৫ ঘন্টা বাকি',
    'days': '২৯ দিন বাকি',
    },
    ];


    return Scaffold(
      appBar: AppBar(
        title: const Text('Courses'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.72,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemCount: courses.length,
    itemBuilder: (context, index) {
    final course = courses[index];

    return CourseCard(course: course
    );

    },
        ),
      ),
    );
    }
    }
