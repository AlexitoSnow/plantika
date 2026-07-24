import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:plantika/core/router/app_routes.dart';
import 'package:plantika/core/themes/app_theme.dart';
import 'package:plantika/core/widgets/bouncing_plantika.dart';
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
      return const Scaffold(
        backgroundColor: AppColors.background,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              BouncingPlantika(size: 160),
              SizedBox(height: 32),
              Text(
                'Buscando tu\nplanta ideal...',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                  color: AppColors.primaryDark,
                  height: 1.2,
                ),
              ),
              SizedBox(height: 24),
              CircularProgressIndicator(
                color: AppColors.primaryDark,
                strokeWidth: 3,
              ),
            ],
          ),
        ),
      );
    }

    final height = MediaQuery.sizeOf(context).height;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Top Progress Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Pregunta ${quizState.currentStep} de ${quizQuestions.length}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: AppColors.primaryDark,
                      letterSpacing: 1.1,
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
              const SizedBox(height: 12),
              
              // Progress Bar
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: quizState.currentStep / quizQuestions.length,
                  minHeight: 8,
                  backgroundColor: AppColors.surface,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    AppColors.primaryDark,
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // Main Quiz Card
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(32),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(40),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primaryDark.withOpacity(0.05),
                        blurRadius: 24,
                        offset: const Offset(0, 12),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // Question Icon & Title
                      Text(
                        currentQuestion.icon,
                        style: const TextStyle(fontSize: 56),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        currentQuestion.title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w900,
                          color: AppColors.primaryDark,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 40),

                      // Options
                      Expanded(
                        child: ListView.separated(
                          padding: EdgeInsets.zero,
                          itemCount: currentQuestion.options.length,
                          separatorBuilder: (_, _) => const SizedBox(height: 16),
                          itemBuilder: (context, index) {
                            final option = currentQuestion.options[index];
                            final isSelected = selectedOption == option;

                            return GestureDetector(
                              onTap: () => notifier.selectOption(option),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(vertical: 18),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? AppColors.primaryDark
                                      : AppColors.surface,
                                  borderRadius: BorderRadius.circular(50),
                                  boxShadow: [
                                    if (isSelected)
                                      BoxShadow(
                                        color: AppColors.primaryDark.withOpacity(0.3),
                                        blurRadius: 12,
                                        offset: const Offset(0, 6),
                                      ),
                                  ],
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
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Bottom Controls
              Row(
                children: [
                  if (quizState.currentStep > 1) ...[
                    Expanded(
                      flex: 1,
                      child: ElevatedButton(
                        onPressed: notifier.previousStep,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.surface,
                          foregroundColor: AppColors.primaryDark,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: const Text(
                          'ATRÁS',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                  ],
                  Expanded(
                    flex: 2,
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
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        elevation: selectedOption == null ? 0 : 6,
                        shadowColor:
                            AppColors.primaryDark.withOpacity(0.4),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: Text(
                        quizState.currentStep < quizQuestions.length
                            ? 'SIGUIENTE'
                            : 'VER RESULTADO',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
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
