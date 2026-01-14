import 'package:flutter/material.dart';
import '../style/app_assets.dart' show AppAssets;
import 'screen_one.dart';

class ScreenZero extends StatelessWidget {
  const ScreenZero({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Positioned(
            top: 20,
            left: 0,
            child: SizedBox(
              width: 370,
              child: Image.asset(
                AppAssets.frame,
                fit: BoxFit.contain,
              ),
            ),
          ),
          Positioned.fill(
            left: 15,
            child: Padding(
              padding: const EdgeInsets.only(top: 40),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Explore \n The  \n Universe",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 50,
            left: 10,
            right: 10,
            child: SizedBox(
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ScreenOne(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  elevation: 5,
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Explore',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(width: 200),
                    Icon(Icons.arrow_forward, size: 30, color: Colors.white),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}