import 'package:agent_app/common/widgets/custom_text.dart';
import 'package:agent_app/core/constants/app_colors.dart';
import 'package:agent_app/features/message/domain/entities/message_entity.dart';
import 'package:agent_app/features/message/presentation/bloc/chat/chat_cubit.dart';
import 'package:agent_app/features/message/presentation/widgets/message_bubble.dart';
import 'package:agent_app/features/message/presentation/widgets/message_input_bar.dart';
import 'package:agent_app/service_locator.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class MessagePage extends StatefulWidget {
  final int? conversationId;
  final String ownerName;
  final int propertyId;
  final String receiverId;
  

  const MessagePage({
    super.key,
    required this.ownerName,
    required this.propertyId,
    this.conversationId, required this.receiverId,
  });

  @override
  State<MessagePage> createState() => _MessagePageState();
}

class _MessagePageState extends State<MessagePage> {
  late final ChatCubit _chatCubit;
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _chatCubit = ChatCubit(
      getMessagesUseCase: sl(),
      sendMessageUseCase: sl(),
      markAsReadUseCase: sl(),
      findConversationIdUseCase: sl(),
      propertyId: widget.propertyId,
      receiverId: widget.receiverId,
      conversationId: widget.conversationId,
    )..loadMessages();
    
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    _chatCubit.close();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _onSendPressed() {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    _chatCubit.sendMessage(
      receiverId: widget.receiverId,
      content: text,
      propertyId: widget.propertyId,
    );
    _messageController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _chatCubit,
      child: Scaffold(    
        backgroundColor: AppColors.thirdColor,
        appBar: AppBar(
          leading: GestureDetector(
            onTap: () => Navigator.maybePop(context),
           
            child: Icon(CupertinoIcons.arrow_left,color: Colors.white,)),
          backgroundColor: AppColors.primaryColor,
          title: CustomText(
            text: widget.ownerName,
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        body: Column(
          children: [
            Expanded(
              child: BlocConsumer<ChatCubit, ChatState>(
                listener: (context, state) {
                  if (state is ChatLoaded || state is ChatSendError) {
                    _scrollToBottom();
                  }
                  if (state is ChatSendError) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(state.message)),
                    );
                  }
                },
                builder: (context, state) {
                  if (state is ChatLoading || state is ChatInitial) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (state is ChatError) {
                    return Center(
                      child: CustomText(
                        text: state.message,
                        color: AppColors.dangerColor,
                        fontSize: 14,
                        fontWeight: FontWeight.normal,
                      ),
                    );
                  }

                  final messages = state is ChatLoaded
                      ? state.messages
                      : (state as ChatSendError).messages;

                  if (messages.isEmpty) {
                    return Center(
                      child: CustomText(
                        text: 'ابدأ المحادثة الآن',
                        color: AppColors.grayColor,
                        fontSize: 14,
                        fontWeight: FontWeight.normal,
                      ),
                    );
                  }

                  return ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.all(12),
                    itemCount: messages.length,
                    itemBuilder: (context, index) {
                       final message = messages[index];
                       final isMine = message.senderId.toString() != widget.receiverId;
                       return  MessageBubble(message: message,isMine: isMine,);
                    }
                       
                  );
                },
              ),
            ),
            MessageInputBar(
              controller: _messageController,
              onSend: _onSendPressed,
            ),
          ],
        ),
      ),
    );
  }
}


