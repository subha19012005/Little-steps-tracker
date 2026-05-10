import 'package:flutter/material.dart';

class SyncScreen extends StatefulWidget {
  const SyncScreen({super.key});

  @override
  State<SyncScreen> createState() =>
      _SyncScreenState();
}

class _SyncScreenState
    extends State<SyncScreen> {

  bool isSyncing = false;

  Future<void> syncData() async {

    setState(() {
      isSyncing = true;
    });

    // Fake sync delay
    await Future.delayed(
      const Duration(seconds: 2),
    );

    setState(() {
      isSyncing = false;
    });

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content:
            Text("Data synced successfully"),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Offline Sync"),
        backgroundColor: Colors.blue,
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            mainAxisAlignment:
                MainAxisAlignment.center,

            children: [

              const Icon(
                Icons.cloud_sync,
                size: 100,
                color: Colors.blue,
              ),

              const SizedBox(height: 20),

              const Text(
                "Offline Data Ready",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "Your data is stored locally and ready to sync.",
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 40),

              SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton(
                  onPressed:
                      isSyncing ? null : syncData,

                  child: isSyncing

                      ? const CircularProgressIndicator(
                          color: Colors.white,
                        )

                      : const Text(
                          "Sync Now",
                          style:
                              TextStyle(fontSize: 18),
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