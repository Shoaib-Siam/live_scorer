import 'package:flutter/material.dart';
import '../models/live_score.dart';

class MatchInfoScreen extends StatefulWidget {
  static const String name = "/matchInfoScreen";

  final MatchModel model;

  const MatchInfoScreen({super.key, required this.model});

  @override
  State<MatchInfoScreen> createState() => _MatchInfoScreenState();
}

class _MatchInfoScreenState extends State<MatchInfoScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F5F5),
      appBar: AppBar(
        title: Text(
          widget.model.id,
          style: const TextStyle(fontSize: 20, color: Colors.white),
        ),
        backgroundColor: const Color(0xFF0D47A1), // dark navy
        elevation: 0,
      ),

      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Card(
          color: Colors.white,
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                /// first row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    /// Team 1
                    Column(
                      children: [
                        CircleAvatar(
                          radius: 35,
                          backgroundColor: Color(0xFF1E88E5), // primary blue
                          child: Text(
                            widget.model.team1Name[0], // first letter
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          widget.model.team1Name,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ],
                    ),

                    /// Score
                    Text(
                      "${widget.model.team1Score} : ${widget.model.team2Score}",
                      style: const TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0D47A1), // dark navy for emphasis
                      ),
                    ),

                    /// Team 2
                    Column(
                      children: [
                        CircleAvatar(
                          radius: 35,
                          backgroundColor: Color(0xFFFFC107), // amber
                          child: Text(
                            widget.model.team2Name[0], // first letter
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          widget.model.team2Name,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                /// Match Time Info
                Text(
                  "Current Time: ${widget.model.currentTime}",
                  style: Theme.of(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(color: Colors.grey[700]),
                ),
                const SizedBox(height: 6),
                Text(
                  "Total Time: ${widget.model.matchTime}",
                  style: Theme.of(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(color: Colors.grey[700]),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
