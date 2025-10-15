import 'package:flutter/material.dart';
import 'quiz_screen.dart';

class ResultPage extends StatelessWidget {
  final int totalScore;
  final int maxScore;
  const ResultPage({required this.totalScore, required this.maxScore, super.key});

  String _resultMessage(double percent) {
    if (percent >= 85) return '🌟 Excellent! You scored very high.';
    if (percent >= 60) return '👏 Great! You scored above average.';
    if (percent >= 40) return '🙂 Not bad — room to explore more.';
    return '💡 Thanks for trying — interesting results!';
  }

  @override
  Widget build(BuildContext context) {
    final percent = (totalScore / maxScore) * 100;
    final rounded = percent.round();

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6D83F2), Color(0xFF9FA8DA)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: 1),
              duration: const Duration(milliseconds: 700),
              builder: (context, value, child) => Opacity(
                opacity: value,
                child: Transform.scale(
                  scale: 0.9 + (0.1 * value),
                  child: child,
                ),
              ),
              child: Card(
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Your Result',
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        '$totalScore / $maxScore',
                        style: const TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                          color: Colors.blueAccent,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        '$rounded%',
                        style: const TextStyle(fontSize: 22, color: Colors.grey),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        _resultMessage(percent),
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 16),
                      ),
                      const SizedBox(height: 28),
                      ElevatedButton.icon(
                        onPressed: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(builder: (_) => const QuizPage()),
                          );
                        },
                        icon: const Icon(Icons.restart_alt),
                        label: const Text('Restart Quiz'),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 32),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
