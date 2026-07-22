class QuizQuestion {
  final int step;
  final String icon;
  final String title;
  final List<String> options;

  const QuizQuestion({
    required this.step,
    required this.icon,
    required this.title,
    required this.options,
  });
}

class QuizState {
  final int currentStep;
  final Map<int, String> answers;
  final bool isLoadingResult;

  const QuizState({
    this.currentStep = 1,
    this.answers = const {},
    this.isLoadingResult = false,
  });

  QuizState copyWith({
    int? currentStep,
    Map<int, String>? answers,
    bool? isLoadingResult,
  }) {
    return QuizState(
      currentStep: currentStep ?? this.currentStep,
      answers: answers ?? this.answers,
      isLoadingResult: isLoadingResult ?? this.isLoadingResult,
    );
  }
}
