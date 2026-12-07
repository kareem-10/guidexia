import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tourist_app/core/functions/show_toast.dart';
import 'package:tourist_app/features/ai_assistant/view/screens/ai_trip_planner_screen.dart';
import 'package:tourist_app/features/ai_assistant/view/widgets/chat_header.dart';
import 'package:tourist_app/features/ai_assistant/view/widgets/chat_history_drawer.dart';
import 'package:tourist_app/features/ai_assistant/view/widgets/chat_input.dart';
import 'package:tourist_app/features/ai_assistant/view/widgets/chat_messages_list.dart';
import 'package:tourist_app/features/ai_assistant/view_model/cubit/ai_cubit.dart';
import 'package:tourist_app/features/ai_assistant/view_model/cubit/ai_state.dart';

class AiChatScreen extends StatefulWidget {
  const AiChatScreen({super.key});

  @override
  State<AiChatScreen> createState() => _AiChatScreenState();
}

class _AiChatScreenState extends State<AiChatScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final ScrollController _scrollController = ScrollController();

  void _sendMessage(String message) {
    context.read<AiCubit>().sendMessage(message);
    _scrollToBottom();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scrollController.hasClients) return;

      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
      );
    });
  }

  void _openTripPlanner() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BlocProvider.value(
          value: context.read<AiCubit>(),
          child: const AiTripPlannerScreen(),
        ),
      ),
    );
  }

  void _startNewChat() {
    context.read<AiCubit>().startNewChat();
    _scaffoldKey.currentState?.closeEndDrawer();
  }

  void _openHistory() {
    FocusManager.instance.primaryFocus?.unfocus();

    context.read<AiCubit>().loadChatSessions();

    _scaffoldKey.currentState?.openEndDrawer();
  }

  void _selectSession(int sessionId) {
    _scaffoldKey.currentState?.closeEndDrawer();

    context.read<AiCubit>().selectChatSession(sessionId);
  }

  void _goBack() {
    FocusManager.instance.primaryFocus?.unfocus();
    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: theme.scaffoldBackgroundColor,

      // The Scaffold body resizes when the keyboard opens.
      resizeToAvoidBottomInset: true,

      endDrawer: ChatHistoryDrawer(
        onNewChat: _startNewChat,
        onPlanTrip: () {
          Navigator.pop(context);
          _openTripPlanner();
        },
        onSelectSession: _selectSession,
      ),
      body: SafeArea(
        child: Column(
          children: [
            ChatHeader(onBack: _goBack, onHistory: _openHistory),

            Divider(
              height: 1,
              color: colors.outlineVariant.withValues(alpha: 0.25),
            ),

            Expanded(
              child: BlocConsumer<AiCubit, AiState>(
                listenWhen: (previous, current) {
                  return (previous.errorMessage != current.errorMessage &&
                          current.errorMessage != null) ||
                      (previous.isLoadingHistory &&
                          !current.isLoadingHistory &&
                          current.errorMessage == null);
                },
                listener: (context, state) {
                  if (state.errorMessage != null) {
                    showToast(state.errorMessage!);
                  } else {
                    _scrollToBottom();
                  }
                },
                builder: (context, state) {
                  return ChatMessagesList(
                    state: state,
                    scrollController: _scrollController,
                    onSuggestionTap: _sendMessage,
                    onPlanTripTap: _openTripPlanner,
                  );
                },
              ),
            ),

            BlocBuilder<AiCubit, AiState>(
              buildWhen: (previous, current) =>
                  previous.isSending != current.isSending,
              builder: (context, state) {
                return ChatInput(
                  isSending: state.isSending,
                  onSend: _sendMessage,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
