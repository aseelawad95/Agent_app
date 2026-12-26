import 'package:agent_app/features/message/domain/entities/find_conversation.dart';
import 'package:agent_app/features/message/domain/entities/message_entity.dart';
import 'package:agent_app/features/message/domain/entities/send_message.dart';
import 'package:agent_app/features/message/domain/usecase/find_conversation_usecase.dart';
import 'package:agent_app/features/message/domain/usecase/get_conversation_message.dart';
import 'package:agent_app/features/message/domain/usecase/mark_read_usecase.dart';
import 'package:agent_app/features/message/domain/usecase/send_message_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';

part 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  final GetConversationMessagesUseCase getMessagesUseCase;
  final SendMessageUseCase sendMessageUseCase;
  final MarkAsReadUseCase markAsReadUseCase;
  final FindConversationIdUseCase findConversationIdUseCase;
  final int propertyId;
  final String receiverId;

  int? conversationId;

  ChatCubit({
    required this.getMessagesUseCase,
    required this.sendMessageUseCase,
    required this.markAsReadUseCase,
    required this.findConversationIdUseCase,
    required this.propertyId,
    required this.receiverId,
    this.conversationId,
  }) : super(ChatInitial());

  List<MessageEntity> get _currentMessages {
    final s = state;
    if (s is ChatLoaded) return s.messages;
    if (s is ChatSendError) return s.messages;
    return <MessageEntity>[];
  }

  Future<void> loadMessages() async {
    emit(ChatLoading());

    if (conversationId == null) {
      final found = await findConversationIdUseCase.call(
        param: FindConversationParams(
          propertyId: propertyId,
          otherUserId: receiverId,
        ),
      );
      if (isClosed) return;

      String? error;
      found.fold(
        (failure) => error = failure.message.toString(),
        (id) => conversationId = id,
      );

      if (error != null) {
        emit(ChatError(error!));
        return;
      }

      if (conversationId == null) {
        debugPrint(
          '[Chat] propertyId=$propertyId receiverId=$receiverId conversationId=null (no conversation yet)',
        );
        emit(const ChatLoaded(messages: []));
        return;
      }
    }

    debugPrint(
      '[Chat] propertyId=$propertyId receiverId=$receiverId conversationId=$conversationId',
    );

    final result = await getMessagesUseCase.call(param: conversationId);
    if (isClosed) return;

    await result.fold(
      (failure) async => emit(ChatError(failure.message.toString())),
      (messages) async {
        debugPrint('[Chat] loaded ${messages.length} messages');
        emit(ChatLoaded(messages: messages));
        await markAsReadUseCase.call(param: conversationId);
      },
    );
  }

  Future<void> sendMessage({
    required String content,
    required int propertyId,
    required String receiverId,
  }) async {
    emit(ChatLoaded(messages: _currentMessages, isSending: true));

    final params = SendMessageParams(
      receiverId: receiverId,
      content: content,
      conversationId: conversationId,
      propertyId: conversationId == null ? propertyId : null,
    );

    final result = await sendMessageUseCase.call(param: params);
    if (isClosed) return;

    result.fold(
      (failure) => emit(ChatSendError(
        messages: _currentMessages,
        message: failure.message.toString(),
      )),
      (sentMessage) {
        conversationId = sentMessage.conversationId;
        emit(ChatLoaded(messages: [..._currentMessages, sentMessage]));
      },
    );
  }
}