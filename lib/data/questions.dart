import 'package:qui_app/models/answer.dart';
import 'package:qui_app/models/question.dart';

const List<Question> sampleQuestions = [
  Question(
    text: 'How do you usually make decisions?',
    answers: [
      Answer(text: 'I rely on logic and analysis', score: 1),
      Answer(text: 'I follow my gut feeling', score: 3),
      Answer(text: 'I ask friends for advice', score: 2),
      Answer(text: 'I go with what feels most exciting', score: 4),
    ],
  ),
  Question(
    text: 'In a group project, what role do you naturally take?',
    answers: [
      Answer(text: 'Leader and organizer', score: 4),
      Answer(text: 'Creative idea generator', score: 3),
      Answer(text: 'Support and helper', score: 2),
      Answer(text: 'Independent contributor', score: 1),
    ],
  ),
  Question(
    text: 'When faced with stress, how do you cope?',
    answers: [
      Answer(text: 'Exercise or physical activity', score: 3),
      Answer(text: 'Meditate or relax quietly', score: 1),
      Answer(text: 'Talk to friends/family', score: 2),
      Answer(text: 'Dive into work or projects', score: 4),
    ],
  ),
  Question(
    text: 'Which of these best describes your social style?',
    answers: [
      Answer(text: 'Outgoing and talkative', score: 4),
      Answer(text: 'Friendly but reserved', score: 2),
      Answer(text: 'Observant and thoughtful', score: 1),
      Answer(text: 'Adventurous and spontaneous', score: 3),
    ],
  ),
  Question(
    text: 'How do you approach learning something new?',
    answers: [
      Answer(text: 'Step by step following instructions', score: 1),
      Answer(text: 'Experiment until it works', score: 3),
      Answer(text: 'Learn by asking someone experienced', score: 2),
      Answer(text: 'Combine multiple approaches creatively', score: 4),
    ],
  ),
];
