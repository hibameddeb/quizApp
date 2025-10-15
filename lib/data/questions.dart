import 'package:qui_app/models/answer.dart';
import 'package:qui_app/models/question.dart';

const List<Question> sampleQuestions = [
  Question(
    text: 'When you have a free weekend, you prefer to:',
    answers: [
      Answer(text: 'Stay home & relax', score: 1),
      Answer(text: 'Go out with friends', score: 3),
      Answer(text: 'Explore a new place', score: 5),
      Answer(text: 'Catch up on personal projects', score: 4),
    ],
  ),
  Question(
    text: 'How do you handle a problem at work?',
    answers: [
      Answer(text: 'Take time to analyze', score: 4),
      Answer(text: 'Ask others for help', score: 3),
      Answer(text: 'Try something risky', score: 5),
      Answer(text: 'Delay until necessary', score: 1),
    ],
  ),
  Question(
    text: 'Pick a snack:',
    answers: [
      Answer(text: 'Fruit', score: 2),
      Answer(text: 'Chocolate', score: 4),
      Answer(text: 'Chips', score: 3),
      Answer(text: 'Ice cream', score: 5),
    ],
  ),
  Question(
    text: 'When learning something new you prefer to:',
    answers: [
      Answer(text: 'Read the manual', score: 2),
      Answer(text: 'Watch videos', score: 3),
      Answer(text: 'Build something hands-on', score: 5),
      Answer(text: 'Ask a friend', score: 4),
    ],
  ),
  Question(
    text: 'Your ideal vacation is:',
    answers: [
      Answer(text: 'Calm beach', score: 2),
      Answer(text: 'Busy city', score: 4),
      Answer(text: 'Backpacking adventure', score: 5),
      Answer(text: 'Resort with activities', score: 3),
    ],
  ),
];