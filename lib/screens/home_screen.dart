import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../models/live_score.dart';
import '../widgets/match_card.dart';
import 'match_info_screen.dart';

class HomeScreen extends StatefulWidget {
  static const String name = "/homeScreen";

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<MatchModel> _matchList = [];
  FirebaseFirestore db = FirebaseFirestore.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F5F5), // light gray background
      appBar: AppBar(
        title: Text("Live Matches", style: TextStyle(fontSize: 20), ),
        centerTitle: true,
        foregroundColor: Colors.white,
        backgroundColor: Color(0xFF0D47A1), // dark navy
        elevation: 0,
        leading: IconButton(
          onPressed: () {},
          icon: Icon(Icons.menu, size: 28, color: Colors.white),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //const SizedBox(height: 10),
              RichText(
                text: TextSpan(
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),
              StreamBuilder<QuerySnapshot>(
                stream: db.collection("matches").snapshots(),

                builder: (context, snapshots) {
                  if (snapshots.hasError) {
                    return Center(child: Text("Something went wrong"));
                  }

                  if (snapshots.connectionState == ConnectionState.waiting) {
                    return Center(
                      child: CircularProgressIndicator(color: Colors.white),
                    );
                  }

                  if (snapshots.hasData) {
                    _matchList.clear();

                    for (QueryDocumentSnapshot doc in snapshots.data!.docs) {
                      MatchModel model = MatchModel(
                        id: doc.id,
                        team1Name: doc["team1"],
                        team2Name: doc["team2"],
                        team1Score: doc["score1"],
                        team2Score: doc["score2"],
                        currentTime: doc["time"],
                        matchTime: doc["totalTime"],
                      );

                      _matchList.add(model);
                    }
                  }

                  return ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),

                    itemBuilder: (context, index) {
                      final model = _matchList[index];

                      return MatchCard(
                        onclick: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  MatchInfoScreen(model: model),
                            ),
                          );
                        },
                        model: model,
                      );
                    },
                    itemCount: _matchList.length,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
