import 'package:flutter/material.dart';

class Bottomnavigationbar extends StatelessWidget {
  const Bottomnavigationbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  decoration: BoxDecoration(color: Colors.white),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Image.asset("assets/png/store 1.png"),
                      Image.asset("assets/png/Group 36839.png"),
                      Image.asset("assets/png/Group 1000004310.png"),

                      Image.asset("assets/png/Group 36838.png"),
                    ],
                  ),
                ),
              );
  }
}