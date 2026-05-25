import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TextFormFieldsScreen(),
    );
  }
}

class TextFormFieldsScreen extends StatelessWidget {
  const TextFormFieldsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter TextForm Fields'),
        backgroundColor: Colors.blue,
      ),

      // الحل هنا
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              const SizedBox(height: 40),

              // First TextFormField - Simple with icon
              TextFormField(
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.person, color: Colors.teal),
                  labelText: 'Enter your Name',
                  border: InputBorder.none,
                ),
              ),

              const SizedBox(height: 20),

              // Second TextFormField - Orange with underline
              TextFormField(
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.person, color: Colors.orange),
                  labelText: 'Enter your Name',
                  labelStyle: TextStyle(color: Colors.orange),

                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.orange),
                  ),

                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.orange, width: 2),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Third TextFormField - Blue with background
              TextFormField(
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.person, color: Colors.blue),

                  labelText: 'Enter your Name',

                  labelStyle: const TextStyle(color: Colors.blue),

                  filled: true,
                  fillColor: Colors.blue.shade50,

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Fourth TextFormField - Green with background
              TextFormField(
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.person, color: Colors.green),

                  labelText: 'Enter your Name',

                  labelStyle: const TextStyle(color: Colors.green),

                  filled: true,
                  fillColor: Colors.green.shade50,

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Fifth TextFormField - Red with border
              TextFormField(
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.person, color: Colors.red),

                  labelText: 'Enter your Name',

                  labelStyle: const TextStyle(color: Colors.red),

                  filled: true,
                  fillColor: Colors.red.shade50,

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: Colors.red),
                  ),

                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: Colors.red, width: 2),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
