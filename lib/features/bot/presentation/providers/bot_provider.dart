import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:plantika/features/bot/domain/domain.dart';
import 'package:plantika/features/settings/presentation/providers/settings_provider.dart';

part 'bot_provider.g.dart';

@riverpod
class BotChatNotifier extends _$BotChatNotifier {
  @override
  List<ChatMessage> build() {
    final profile = ref.watch(profileProvider);
    final firstName = profile.name.split(' ').first;
    final userName = firstName.isNotEmpty ? firstName : 'amigo';

    return [
      ChatMessage(
        id: '1',
        text:
            '👋 ¡Hola $userName! Soy Plantika Bot 🌿 ¿En qué puedo ayudarte con tus plantas hoy?',
        sender: MessageSender.bot,
        timestamp: DateTime.now(),
      ),
    ];
  }

  Future<void> sendMessage(String text, {String? selectedPlant}) async {
    if (text.trim().isEmpty) return;

    final userMsg = ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: text.trim(),
      sender: MessageSender.user,
      timestamp: DateTime.now(),
    );

    const typingMsgId = 'typing_temp';
    final typingMsg = ChatMessage(
      id: typingMsgId,
      text: 'escribiendo...',
      sender: MessageSender.bot,
      isTyping: true,
      timestamp: DateTime.now(),
    );

    // Append user message + temporary typing indicator
    state = [...state, userMsg, typingMsg];

    // Wait 1 second offline delay
    await Future<void>.delayed(const Duration(seconds: 1));

    // Generate static response based on user input keywords & selected plant
    final responseText = _getStaticResponse(text, selectedPlant);

    final botMsg = ChatMessage(
      id: (DateTime.now().millisecondsSinceEpoch + 1).toString(),
      text: responseText,
      sender: MessageSender.bot,
      timestamp: DateTime.now(),
    );

    // Replace typing message with static response
    state = [
      for (final msg in state)
        if (msg.id != typingMsgId) msg,
      botMsg,
    ];
  }

  String _getStaticResponse(String query, String? selectedPlant) {
    final lower = query.toLowerCase();
    final plantName = selectedPlant ?? 'tu planta';

    if (lower.contains('riego') ||
        lower.contains('regar') ||
        lower.contains('agua')) {
      return '💧 Para $plantName, te sugiero revisar la tierra antes. Recuerda que un exceso de agua es más peligroso que la sequía. ¿Quieres que programemos un recordatorio?';
    }

    if (lower.contains('enferma') ||
        lower.contains('hongo') ||
        lower.contains('hoja') ||
        lower.contains('amarilla')) {
      return '🍂 Veo que algo te preocupa en las hojas de $plantName. En lugar de adivinar, ¿por qué no presionas el botón de "🔍 Diagnosticar mi planta" para que analice la foto directamente?';
    }

    if (lower.contains('luz') ||
        lower.contains('sol') ||
        lower.contains('lugar')) {
      return '☀️ La iluminación correcta cambia todo. Si notas que $plantName no crece bien, usa el botón "🏡 Escanear zona" para medir si recibe los lux necesarios.';
    }

    if (lower.contains('compartir') ||
        lower.contains('mostrar') ||
        lower.contains('comunidad') ||
        lower.contains('foro') ||
        lower.contains('amigos') ||
        lower.contains('social')) {
      return '🌿 ¡Me encanta esa idea! Recuerda que no estás solo en esto. Puedes ir a nuestra pestaña de "Comunidad" aquí abajo para publicar fotos de tus logros, presumir a tus plantitas o pedir consejos a otros plantelovers. ¡Allí nos leemos! 💬';
    }

    return 'Hmm, no estoy seguro sobre eso. Prueba preguntarme sobre el riego, luz o síntomas de enfermedad de $plantName. ¡Estoy para ayudarte! 🌿';
  }
}
