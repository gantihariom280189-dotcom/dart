
import 'dart:async';
import 'dart:io';
import 'dart:isolate';

// Global variable to store the isolate.
Isolate? geekIsolate;

// Function to start the isolate.
Future<void> startGeekProcess() async {
  // Create a port to receive messages.
  final ReceivePort receivePort = ReceivePort();

  // Spawn the isolate.
  geekIsolate = await Isolate.spawn(
    geekWorker,
    receivePort.sendPort,
  );

  // Listen for messages from the isolate.
  receivePort.listen((message) {
    stdout.writeln(message);
  });
}

// Worker isolate function.
void geekWorker(SendPort sendPort) {
  int counter = 0;

  // Send a message every 2 seconds.
  Timer.periodic(const Duration(seconds: 2), (timer) {
    counter++;

    sendPort.send('Welcome to GeeksForGeeks $counter');
  });
}

// Function to stop the isolate.
void stopGeekProcess() {
  if (geekIsolate != null) {
    stdout.writeln(
      '--------------Stopping Geek Isolate--------------',
    );

    // Immediately stop the isolate.
    geekIsolate!.kill(priority: Isolate.immediate);

    geekIsolate = null;
  }
}

// Main function.
Future<void> main() async {
  stdout.writeln(
    '--------------Starting Geek Isolate--------------',
  );

  // Start the isolate.
  await startGeekProcess();

  stdout.writeln('Press Enter to quit');

  // Wait for the user to press Enter.
  await stdin.first;

  // Stop the isolate.
  stopGeekProcess();

  stdout.writeln('Goodbye Geek!');

  // Exit the application.
  exit(0);
}
