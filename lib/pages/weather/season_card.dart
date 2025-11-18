import 'package:flutter/material.dart';
import 'package:w8_weather_challenge/pages/weather/images.dart';

class SeasonCard extends StatefulWidget {
  final String label;

  const SeasonCard({super.key, required this.label});

  @override
  State<SeasonCard> createState() => _SeasonCardState();
}

class _SeasonCardState extends State<SeasonCard> {
  int seasonIndex = 0;

  onPressedSeason() {
    setState(() {
      if (seasonIndex == images.length - 1) {
        seasonIndex = 0;
      } else {
        seasonIndex++;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(border: Border.all(color: Colors.grey)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: Colors.grey, width: 1)),
            ),
            child: GestureDetector(
              onTap: () {
                onPressedSeason();
              },
              child: Image.asset(images[seasonIndex], fit: BoxFit.cover),
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: Text(
              widget.label,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}
