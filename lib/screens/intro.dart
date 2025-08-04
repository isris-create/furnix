import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:funix/components/button.dart';

class Intro extends StatelessWidget {
  const Intro({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background image
          SizedBox(
            height: double.infinity,
            width: double.infinity,
            child: Image.asset('lib/images/fu.jpg', fit: BoxFit.cover),
          ),

          // Dark overlay
          Opacity(
            opacity: 0.6,
            child: Container(
              height: double.infinity,
              width: double.infinity,
              color: Colors.black,
            ),
          ),

          // Animated content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                      'Unique Furniture with good quality',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    )
                    .animate()
                    .fadeIn(duration: 800.ms)
                    .slideY(begin: 0.5, end: 0, curve: Curves.easeOutBack),

                const SizedBox(height: 20),

                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child:
                      Button(
                            onpressed: () {
                              Navigator.pushNamed(context, '/Intro');
                            },
                            child: 'Continue',
                          )
                          .animate()
                          .fadeIn(duration: 1000.ms)
                          .slideY(begin: 1, end: 0, curve: Curves.easeOutBack),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
