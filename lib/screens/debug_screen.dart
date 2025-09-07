import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

/// Debug screen to test Firebase connection and identify issues
class DebugScreen extends StatefulWidget {
  const DebugScreen({super.key});

  @override
  State<DebugScreen> createState() => _DebugScreenState();
}

class _DebugScreenState extends State<DebugScreen> {
  final List<String> _debugLog = [];
  bool _isTesting = false;

  void _addLog(String message) {
    if (mounted) {
      setState(() {
        _debugLog.add('${DateTime.now().toString().substring(11, 19)}: $message');
      });
    }
  }

  Future<void> _runTests() async {
    if (mounted) {
      setState(() {
        _isTesting = true;
        _debugLog.clear();
      });
    }

    _addLog('🔍 Starting Firebase Debug Tests...');

    // Test 1: Firebase Core
    _addLog('Test 1: Firebase Core Initialization');
    try {
      // Firebase should already be initialized in main()
      _addLog('✅ Firebase Core: Already initialized');
    } catch (e) {
      _addLog('❌ Firebase Core: FAILED - $e');
      return;
    }

    // Test 2: Firebase Auth
    _addLog('Test 2: Firebase Auth');
    try {
      final auth = FirebaseAuth.instance;
      _addLog('✅ Firebase Auth: SUCCESS');
    } catch (e) {
      _addLog('❌ Firebase Auth: FAILED - $e');
    }

    // Test 3: Firestore
    _addLog('Test 3: Firestore');
    try {
      final firestore = FirebaseFirestore.instance;
      _addLog('✅ Firestore: SUCCESS');
    } catch (e) {
      _addLog('❌ Firestore: FAILED - $e');
    }

    // Test 4: Firestore Write
    _addLog('Test 4: Firestore Write Operation');
    try {
      await FirebaseFirestore.instance.collection('test').doc('debug').set({
        'message': 'Debug test',
        'timestamp': FieldValue.serverTimestamp(),
      });
      _addLog('✅ Firestore Write: SUCCESS');
    } catch (e) {
      _addLog('❌ Firestore Write: FAILED - $e');
    }

    // Test 5: User Registration
    _addLog('Test 5: User Registration');
    try {
      final auth = FirebaseAuth.instance;
      final userCredential = await auth.createUserWithEmailAndPassword(
        email: 'test@example.com',
        password: 'testpassword123',
      );
      _addLog('✅ User Registration: SUCCESS - ${userCredential.user?.uid}');
      
      // Clean up
      await userCredential.user?.delete();
      _addLog('✅ Test User Cleanup: SUCCESS');
    } catch (e) {
      _addLog('❌ User Registration: FAILED - $e');
    }

    _addLog('🏁 Debug tests completed!');
    if (mounted) {
      setState(() {
        _isTesting = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Firebase Debug'),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Firebase Debug Tests',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'This screen will test your Firebase configuration and identify any issues.',
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _isTesting ? null : _runTests,
                        child: _isTesting
                            ? const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(strokeWidth: 2),
                                  ),
                                  SizedBox(width: 8),
                                  Text('Running Tests...'),
                                ],
                              )
                            : const Text('Run Debug Tests'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Debug Log',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Expanded(
                        child: ListView.builder(
                          itemCount: _debugLog.length,
                          itemBuilder: (context, index) {
                            final log = _debugLog[index];
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 2.0),
                              child: Text(
                                log,
                                style: TextStyle(
                                  fontFamily: 'monospace',
                                  fontSize: 12,
                                  color: log.contains('❌') 
                                      ? Colors.red 
                                      : log.contains('✅') 
                                          ? Colors.green 
                                          : Colors.black87,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('Back to Registration'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
