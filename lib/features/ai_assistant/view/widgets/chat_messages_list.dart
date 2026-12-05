import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:tourist_app/features/ai_assistant/view/widgets/chat_message_bubble.dart';
import 'package:tourist_app/features/ai_assistant/view/widgets/typing_indicator.dart';
import 'package:tourist_app/features/ai_assistant/view/widgets/welcome_section.dart';
import 'package:tourist_app/features/ai_assistant/view_model/cubit/ai_state.dart';

class ChatMessagesList extends StatelessWidget {
  final AiState state;
  final ScrollController scrollController;
  final ValueChanged<String> onSuggestionTap;
  final VoidCallback onPlanTripTap;

  const ChatMessagesList({
    super.key,
    required this.state,
    required this.scrollController,
    required this.onSuggestionTap,
    required this.onPlanTripTap,
  });

  @override
  Widget build(BuildContext context) {
    if (state.isLoadingHistory) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.messages.isEmpty) {
      return SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: EdgeInsets.only(bottom: 16.h),
        child: WelcomeSection(
          onSuggestionTap: onSuggestionTap,
          onPlanTripTap: onPlanTripTap,
        ),
      );
    }

    return ListView.builder(
      controller: scrollController,
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: EdgeInsets.only(top: 16.h, bottom: 20.h),
      itemCount: state.messages.length + (state.isSending ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == state.messages.length) {
          return const TypingIndicator();
        }

        return ChatMessageBubble(message: state.messages[index]);
      },
    );
  }
}
