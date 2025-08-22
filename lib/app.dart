import 'package:flutter/material.dart';
import 'package:live_scorer/screens/home_screen.dart';

class LiveScorer extends StatelessWidget {
  const LiveScorer({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //  home: HomeScreen(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: const TextTheme(
          titleSmall: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 19,
            color: Colors.black,
          ),
        ),
      ),

      initialRoute: HomeScreen.name,

      routes: {
        HomeScreen.name: (context) => HomeScreen(),

        //  MatchInfoScreen.name : (context) => MatchInfoScreen()
      },
    );
  }
}
