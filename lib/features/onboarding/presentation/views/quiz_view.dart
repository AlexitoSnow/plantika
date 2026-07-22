import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:plantika/core/router/app_routes.dart';
import 'package:plantika/core/themes/app_theme.dart';
import 'package:plantika/features/onboarding/presentation/providers/quiz_provider.dart';

class QuizView extends ConsumerWidget {
  const QuizView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final quizState = ref.watch(quizProvider);
    final notifier = ref.read(quizProvider.notifier);

    final currentQuestion = quizQuestions.firstWhere(
      (q) => q.step == quizState.currentStep,
    );

    final selectedOption = quizState.answers[quizState.currentStep];
    final progressPercentage =
        (quizState.currentStep / quizQuestions.length * 100).toInt();

    if (quizState.isLoadingResult) {
      return Scaffold(
        backgroundColor: AppColors.background,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 16,
            children: const [
              Text('🌴', style: TextStyle(fontSize: 80)),
              Text(
                'Buscando tu planta ideal...',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryDark,
                ),
              ),
              CircularProgressIndicator(color: AppColors.primaryDark),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            spacing: 20,
            children: [
              // Top Progress Indicator
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Pregunta ${quizState.currentStep} de ${quizQuestions.length}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: AppColors.primaryDark,
                    ),
                  ),
                  Text(
                    '$progressPercentage%',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: AppColors.primaryDark,
                    ),
                  ),
                ],
              ),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: quizState.currentStep / quizQuestions.length,
                  minHeight: 10,
                  backgroundColor: AppColors.surface,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    AppColors.primaryDark,
                  ),
                ),
              ),

              // Question Card
              DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.primaryDark, width: 2),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 28,
                  ),
                  child: Column(
                    children: [
                      Text(
                        currentQuestion.icon,
                        style: const TextStyle(fontSize: 48),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        currentQuestion.title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryDark,
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Dynamic Options List
              Expanded(
                child: ListView.separated(
                  itemCount: currentQuestion.options.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final option = currentQuestion.options[index];
                    final isSelected = selectedOption == option;

                    return GestureDetector(
                      onTap: () => notifier.selectOption(option),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.primaryDark
                              : AppColors.surface,
                          borderRadius: BorderRadius.circular(50),
                          border: Border.all(
                            color: isSelected
                                ? AppColors.primaryDark
                                : AppColors.primaryLightVariant,
                            width: 2,
                          ),
                        ),
                        child: Text(
                          option,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: isSelected
                                ? AppColors.onPrimary
                                : AppColors.primaryDark,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              // Bottom Navigation Controls (Atrás / Siguiente / Ver resultado)
              Row(
                spacing: 12,
                children: [
                  if (quizState.currentStep > 1)
                    Expanded(
                      child: OutlinedButton(
                        onPressed: notifier.previousStep,
                        child: const Text('Atrás'),
                      ),
                    ),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: selectedOption == null
                          ? null
                          : () async {
                              if (quizState.currentStep <
                                  quizQuestions.length) {
                                notifier.nextStep();
                              } else {
                                await notifier.submitQuiz();
                                if (context.mounted) {
                                  context.go(AppRoutes.quizResult);
                                }
                              }
                            },
                      child: Text(
                        quizState.currentStep < quizQuestions.length
                            ? 'Siguiente'
                            : 'Ver resultado',
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
