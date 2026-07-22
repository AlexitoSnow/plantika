import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:plantika/features/onboarding/domain/domain.dart';

part 'quiz_provider.g.dart';

const List<QuizQuestion> quizQuestions = [
  QuizQuestion(
    step: 1,
    icon: '📅',
    title: '¿Cuántos días trabajas a la semana?',
    options: ['1-3 días', '2-5 días', '3-7 días'],
  ),
  QuizQuestion(
    step: 2,
    icon: '⏰',
    title: '¿Cuánto tiempo libre tienes al día?',
    options: ['Menos de 1 hora', 'Más de 1 hora', '3 horas', '5 horas'],
  ),
  QuizQuestion(
    step: 3,
    icon: '☀️',
    title: '¿Tienes lugares donde entra la luz del sol?',
    options: ['Sí', 'No'],
  ),
  QuizQuestion(
    step: 4,
    icon: '🌿',
    title: '¿Qué tamaño de plantas prefieres?',
    options: ['Pequeñas', 'Medianas', 'Grandes'],
  ),
];

@riverpod
class QuizNotifier extends _$QuizNotifier {
  @override
  QuizState build() {
    return const QuizState();
  }

  void selectOption(String option) {
    final updatedAnswers = Map<int, String>.from(state.answers);
    updatedAnswers[state.currentStep] = option;
    state = state.copyWith(answers: updatedAnswers);
  }

  void nextStep() {
    if (state.currentStep < quizQuestions.length) {
      state = state.copyWith(currentStep: state.currentStep + 1);
    }
  }

  void previousStep() {
    if (state.currentStep > 1) {
      state = state.copyWith(currentStep: state.currentStep - 1);
    }
  }

  Future<void> submitQuiz() async {
    state = state.copyWith(isLoadingResult: true);
    await Future<void>.delayed(const Duration(seconds: 2));
    state = state.copyWith(isLoadingResult: false);
  }

  void reset() {
    state = const QuizState();
  }
}
