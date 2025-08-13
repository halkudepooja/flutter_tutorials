import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:retry/retry.dart';

// 
class RetryDemoApp extends StatelessWidget {
  const RetryDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'API Retry Demo',
      home: RetryHomePage(),
    );
  }
}

class RetryHomePage extends StatefulWidget {
  @override
  _RetryHomePageState createState() => _RetryHomePageState();
}

class _RetryHomePageState extends State<RetryHomePage> {
  String result = "Press button to fetch data";

  Future<String> fetchDataWithRetry() async {
    final url = Uri.parse('https://jsonplaceholder.typicode.com/posts/1');

    final r = RetryOptions(
      maxAttempts: 4,
      delayFactor: const Duration(seconds: 1), // exponential backoff
    );

    try {
      final response = await r.retry(
        () => http
            .get(url)
            .timeout(const Duration(seconds: 3)), // Simulate unreliable network
        retryIf: (e) =>
            e is SocketException || e is TimeoutException || e is http.ClientException,
      );

      if (response.statusCode == 200) {
        return response.body;
      } else {
        throw Exception("Failed with status: ${response.statusCode}");
      }
    } catch (e) {
      return "Failed after retries: $e";
    }
  }

  void fetchData() async {
    setState(() {
      result = "Fetching...";
    });

    final data = await fetchDataWithRetry();

    setState(() {
      result = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("API Retry Logic"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: fetchData,
              child: Text("Fetch Data with Retry"),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: SingleChildScrollView(
                child: Text(result),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
