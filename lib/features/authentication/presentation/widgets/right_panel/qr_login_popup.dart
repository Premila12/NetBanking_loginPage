import 'dart:async';
import 'package:flutter/material.dart';

class QRLoginPopup extends StatefulWidget {
  const QRLoginPopup({super.key});

  @override
  State<QRLoginPopup> createState() => _QRLoginPopupState();
}

class _QRLoginPopupState extends State<QRLoginPopup> {
  int secondsRemaining = 105; // 1:45 minutes
  Timer? timer;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    // Cancel existing timer before starting a new one
    timer?.cancel();
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (secondsRemaining > 0) {
        setState(() {
          secondsRemaining--;
        });
      } else {
        timer.cancel();
      }
    });
  }

  String get formattedTime {
    final minutes = (secondsRemaining ~/ 60).toString().padLeft(2, '0');
    final seconds = (secondsRemaining % 60).toString().padLeft(2, '0');
    return "$minutes:$seconds";
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      // Use insetPadding instead of Container margin for better responsiveness
      insetPadding: const EdgeInsets.symmetric(horizontal: 20),
      child: Center(
        child: Container(
          // Constrain the width so it looks good on both Web and Mobile
          constraints: const BoxConstraints(maxWidth: 450),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF1C4D7A), Color(0xFF3C78A8)],
            ),
          ),
          child: Stack(
            children: [
              // CLOSE BUTTON
              Positioned(
                right: 0,
                top: 0,
                child: IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close, color: Colors.white, size: 28),
                ),
              ),

              Column(
                mainAxisSize: MainAxisSize.min, // Prevents vertical overflow
                children: [
                  const SizedBox(height: 10),
                  const Text(
                    "Scan QR to Login",
                    style: TextStyle(
                      fontSize: 22,
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Open HDFC Bank App and Scan the QR Below",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                  const SizedBox(height: 25),

                  // QR IMAGE with Error Handling
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Image.asset(
                      "assets/images/qr_code.png",
                      height: 200,
                      width: 200,
                      // Prevents crash if image is missing
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(
                          Icons.qr_code_2,
                          size: 200,
                          color: Colors.grey,
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 25),

                  // TIMER
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.hourglass_bottom,
                        color: Colors.white70,
                        size: 18,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        "QR expires in $formattedTime mins.",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  // REFRESH BUTTON
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF4D8BFF),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      onPressed: () {
                        setState(() {
                          secondsRemaining = 105;
                        });
                        startTimer(); // Restart the timer loop
                      },
                      child: const Text(
                        "Refresh QR",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
