import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../../l10n/l10n.dart';
import '../../../../shared/error_messages.dart';
import '../../models/chat_message_model.dart';
import '../../models/conversation_model.dart';
import '../cubit/chat_thread_cubit.dart';

class ChatThreadScreen extends StatelessWidget {
  const ChatThreadScreen({super.key, required this.conversation});

  final ConversationModel conversation;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ChatThreadCubit>(
      create: (_) => getIt<ChatThreadCubit>(param1: conversation.id),
      child: _ChatThreadView(conversation: conversation),
    );
  }
}

class _ChatThreadView extends StatelessWidget {
  const _ChatThreadView({required this.conversation});

  final ConversationModel conversation;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final peerName = conversation.peerName.trim().isEmpty
        ? l10n.chatSellerFallbackName
        : conversation.peerName;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black87,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              peerName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            if (conversation.listingTitle.isNotEmpty)
              Text(
                conversation.listingTitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 12, color: Colors.blue),
              ),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: BlocBuilder<ChatThreadCubit, ChatThreadState>(
                builder: (context, state) {
                  if (state.isLoading && state.messages.isEmpty) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (state.errorKey != null && state.messages.isEmpty) {
                    return _ThreadError(
                      errorKey: state.errorKey!,
                      onRetry: () => context.read<ChatThreadCubit>().retry(),
                    );
                  }

                  if (state.messages.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text(
                          l10n.chatThreadEmpty,
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: Colors.black54),
                        ),
                      ),
                    );
                  }

                  final messages = state.messages.reversed.toList(
                    growable: false,
                  );
                  return ListView.builder(
                    reverse: true,
                    padding: const EdgeInsets.all(16),
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    itemCount: messages.length,
                    itemBuilder: (context, index) => _MessageBubble(
                      message: messages[index],
                      isMine: messages[index].senderId == state.userId,
                    ),
                  );
                },
              ),
            ),
            BlocBuilder<ChatThreadCubit, ChatThreadState>(
              buildWhen: (previous, current) =>
                  previous.isSending != current.isSending ||
                  previous.sendErrorKey != current.sendErrorKey,
              builder: (context, state) => _MessageComposer(
                isSending: state.isSending,
                sendErrorKey: state.sendErrorKey,
                onSend: (text) =>
                    context.read<ChatThreadCubit>().sendMessage(text),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  const _MessageBubble({required this.message, required this.isMine});

  final ChatMessageModel message;
  final bool isMine;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMine ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.75,
        ),
        decoration: BoxDecoration(
          color: isMine ? Colors.blue : Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: Radius.circular(isMine ? 16 : 4),
            bottomRight: Radius.circular(isMine ? 4 : 16),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              message.body,
              style: TextStyle(
                fontSize: 14,
                height: 1.35,
                color: isMine ? Colors.white : Colors.black87,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              _formatTime(message.createdAt),
              style: TextStyle(
                fontSize: 10,
                color: isMine ? Colors.white70 : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatTime(DateTime value) {
    final hour = value.toLocal().hour.toString().padLeft(2, '0');
    final minute = value.toLocal().minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }
}

class _MessageComposer extends StatefulWidget {
  const _MessageComposer({
    required this.isSending,
    required this.sendErrorKey,
    required this.onSend,
  });

  final bool isSending;
  final String? sendErrorKey;
  final Future<bool> Function(String text) onSend;

  @override
  State<_MessageComposer> createState() => _MessageComposerState();
}

class _MessageComposerState extends State<_MessageComposer> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final text = _controller.text;
    if (text.trim().isEmpty || widget.isSending) return;
    final sent = await widget.onSend(text);
    if (sent && mounted) _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final errorKey = widget.sendErrorKey;

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (errorKey != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: SelectableText(
                messageForErrorKey(l10n, errorKey),
                style: TextStyle(
                  fontSize: 12,
                  color: Theme.of(context).colorScheme.error,
                ),
              ),
            ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  enabled: !widget.isSending,
                  minLines: 1,
                  maxLines: 4,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(
                    hintText: l10n.chatMessageHint,
                    filled: true,
                    fillColor: const Color(0xFFF2F4F7),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ValueListenableBuilder<TextEditingValue>(
                valueListenable: _controller,
                builder: (context, value, _) {
                  final canSend =
                      value.text.trim().isNotEmpty && !widget.isSending;
                  return IconButton.filled(
                    tooltip: l10n.chatSendTooltip,
                    onPressed: canSend ? _send : null,
                    icon: widget.isSending
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.send),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ThreadError extends StatelessWidget {
  const _ThreadError({required this.errorKey, required this.onRetry});

  final String errorKey;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SelectableText(
              messageForErrorKey(l10n, errorKey),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: onRetry,
              child: Text(l10n.retryButtonLabel),
            ),
          ],
        ),
      ),
    );
  }
}
