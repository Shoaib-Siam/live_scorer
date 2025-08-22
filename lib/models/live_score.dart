class MatchModel {
  final String id;
  final String team1Name;
  final int team1Score;
  final String team2Name;
  final int team2Score;
  final String currentTime;
  final String matchTime;

  MatchModel({
    required this.id,
    required this.team1Name,
    required this.team2Name,
    required this.team1Score,
    required this.team2Score,
    required this.currentTime,
    required this.matchTime,
  });

  Map<String, dynamic> toMap() {
    return {
      "team1": team1Name,
      "team2": team2Name,
      "score1": team1Score,
      "score2": team2Score,
      "time": currentTime,
      "totalTime": matchTime,
    };
  }
}
