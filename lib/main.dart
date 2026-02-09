import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'pages/home/page.dart';

void main() {
  runApp(const ProviderScope(child: InterviewAssessment()));
}

class InterviewAssessment extends StatelessWidget {
  const InterviewAssessment({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Interview Assessment App',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const HomePage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Weather App'),
      ),
      body: ListView.separated(
        itemCount: 20,
        separatorBuilder: (_, _) =>
            Divider(height: 1.0, color: Colors.grey.shade100),
        itemBuilder: (context, index) {
          return ListTile(title: Text('Item 1'), onTap: () {});
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
