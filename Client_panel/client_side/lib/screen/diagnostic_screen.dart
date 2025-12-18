import 'package:flutter/material.dart';
import 'package:nexara_cart/utility/constants.dart';
import 'package:nexara_cart/services/http_services.dart';

class DiagnosticScreen extends StatefulWidget {
  const DiagnosticScreen({super.key});

  @override
  State<DiagnosticScreen> createState() => _DiagnosticScreenState();
}

class _DiagnosticScreenState extends State<DiagnosticScreen> {
  String _status = 'Testing connection...';
  Color _statusColor = Colors.orange;

  @override
  void initState() {
    super.initState();
    _testConnection();
  }

  Future<void> _testConnection() async {
    try {
      setState(() {
        _status = 'Server URL: $SERVER_URL\n\nTesting connection...';
        _statusColor = Colors.orange;
      });

      final response = await HttpService().getItems(endpointUrl: '');
      
      if (response.isOk) {
        setState(() {
          _status = '✅ SUCCESS!\n\n'
              'Server URL: $SERVER_URL\n'
              'Status: ${response.statusCode}\n'
              'Response: ${response.body}\n\n'
              'Everything is working correctly!';
          _statusColor = Colors.green;
        });
      } else {
        setState(() {
          _status = '⚠️ API Response Error\n\n'
              'Server URL: $SERVER_URL\n'
              'Status Code: ${response.statusCode}\n'
              'Error: ${response.statusText}\n'
              'Body: ${response.body}';
          _statusColor = Colors.orange;
        });
      }
    } catch (e) {
      setState(() {
        _status = '❌ CONNECTION FAILED\n\n'
            'Server URL: $SERVER_URL\n'
            'Error: $e\n\n'
            'Make sure the backend server is running!';
        _statusColor = Colors.red;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Connection Diagnostic'),
        backgroundColor: _statusColor,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                _statusColor == Colors.green 
                    ? Icons.check_circle 
                    : _statusColor == Colors.red 
                        ? Icons.error 
                        : Icons.info,
                size: 80,
                color: _statusColor,
              ),
              const SizedBox(height: 30),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: SelectableText(
                  _status,
                  style: const TextStyle(
                    fontSize: 16,
                    fontFamily: 'monospace',
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: _testConnection,
                icon: const Icon(Icons.refresh),
                label: const Text('Test Again'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
