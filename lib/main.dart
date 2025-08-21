import 'package:flutter/material.dart';

// Main function to run the application
void main() {
  runApp(const StudentInfoManagerApp());
}

// Root widget of the application
class StudentInfoManagerApp extends StatelessWidget {
  const StudentInfoManagerApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Info Manager',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const StudentInfoScreen(),
    );
  }
}

// Main screen widget, stateful to handle dynamic data
class StudentInfoScreen extends StatefulWidget {
  const StudentInfoScreen({Key? key}) : super(key: key);

  @override
  State<StudentInfoScreen> createState() => _StudentInfoScreenState();
}

class _StudentInfoScreenState extends State<StudentInfoScreen> {
  // State variable for the student counter
  int _studentCount = 0;
  // Global key to identify and validate the form
  final _formKey = GlobalKey<FormState>();

  // Function to increment the student count
  void _incrementCounter() {
    setState(() {
      _studentCount++;
    });
  }

  // Function to decrement the student count
  void _decrementCounter() {
    setState(() {
      if (_studentCount > 0) _studentCount--;
    });
  }

  // Function to validate the login form
  void _validateAndLogin() {
    // The validate() method returns true if the form is valid
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Login Successful!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student Info Manager')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // a. Welcome Dashboard
            Container(
              padding: const EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12.0),
              ),
              child: const Column(
                children: [
                  Text('Mr Dickson', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text('BSc. Information Technology', style: TextStyle(fontSize: 18)),
                  SizedBox(height: 8),
                  Text('University of Energy and Natural Resources', style: TextStyle(fontSize: 16, fontStyle: FontStyle.italic)),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // b. Interactive Notification
            ElevatedButton(
              child: const Text('Show Alert'),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Hello, Mr Dickson! Welcome to the Student Info Manager.')),
                );
              },
            ),
            const SizedBox(height: 20),

            // c. Student Counter
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const Text('Enrolled Students', style: TextStyle(fontSize: 20)),
                    Text('$_studentCount', style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(icon: const Icon(Icons.remove), onPressed: _decrementCounter),
                        IconButton(icon: const Icon(Icons.add), onPressed: _incrementCounter),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // d. Student Login Form
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder()),
                    validator: (value) {
                      if (value == null || !value.contains('@')) return 'Please enter a valid email.';
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    obscureText: true,
                    decoration: const InputDecoration(labelText: 'Password', border: OutlineInputBorder()),
                    validator: (value) {
                      if (value == null || value.length < 6) return 'Password must be at least 6 characters.';
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(onPressed: _validateAndLogin, child: const Text('Login')),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // e. Profile Picture Display
            const Text('Profile Picture', textAlign: TextAlign.center, style: TextStyle(fontSize: 20)),
            const SizedBox(height: 10),
            Center(
              child: SizedBox(
                width: 150,
                height: 150,
                child: Image.network(
                  'https://via.placeholder.com/150', // Placeholder image URL
                  fit: BoxFit.cover, // Ensures the image covers the area
                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.person, size: 100),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}