import '../utils/intent_detector.dart';

enum CopilotWidgetType {
  none,
  pricingCard,
  analyticsCard,
  demandCard,
  marketingCard,
  comparisonCard,
  catalogueCard,
}

class CopilotAction {
  final String label;
  final String route;
  final Map<String, dynamic>? arguments;

  const CopilotAction({
    required this.label,
    required this.route,
    this.arguments,
  });
}

class ChatMessageModel {
  final String id;
  final String text;
  final bool isUser;
  final DateTime timestamp;
  final CopilotIntent? detectedIntent;
  final String? detectedLanguage;
  final List<CopilotAction>? actions;
  final CopilotWidgetType widgetType;
  final Map<String, dynamic>? widgetData;
  final bool isAudio;

  const ChatMessageModel({
    required this.id,
    required this.text,
    required this.isUser,
    required this.timestamp,
    this.detectedIntent,
    this.detectedLanguage,
    this.actions,
    this.widgetType = CopilotWidgetType.none,
    this.widgetData,
    this.isAudio = false,
  });
}
