import 'package:flutter/material.dart';
import 'stotras_data.dart';

void main() {
  runApp(const PraiseApp());
}

class PraiseApp extends StatelessWidget {
  const PraiseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ಯೇಸು ಕ್ರಿಸ್ತನ ಸ್ತೋತ್ರಗಳು',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        scaffoldBackgroundColor: Colors.grey[100],
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 2,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const PraiseHomeScreen(),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}

class PraiseHomeScreen extends StatelessWidget {
  const PraiseHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          '100 ಸ್ತೋತ್ರಗಳು',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: stotras.isEmpty
            ? const Center(child: Text('ಸ್ತೋತ್ರಗಳು ಲಭ್ಯವಿಲ್ಲ'))
            : ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: stotras.length,
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 2,
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.deepPurple[100],
                            foregroundColor: Colors.deepPurple[900],
                            radius: 20,
                            child: Text(
                              '${index + 1}',
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Text(
                              stotras[index],
                              style: const TextStyle(
                                fontSize: 16,
                                height: 1.5,
                              ),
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
