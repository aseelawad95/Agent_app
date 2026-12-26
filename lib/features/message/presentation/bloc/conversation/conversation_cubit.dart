import 'package:agent_app/features/message/domain/entities/conversation_entity.dart';
import 'package:agent_app/features/message/domain/usecase/get_conversation_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'conversation_state.dart';

class ConversationsCubit extends Cubit<ConversationState> {
  final GetConversationsUseCase getConversationsUseCase;

  ConversationsCubit(this.getConversationsUseCase) : super(ConversationInitial());

  Future<void> loadConversations() async {
    if (state is! ConversationsLoaded) emit(ConversationsLoading());

    final result = await getConversationsUseCase.call();
    if (isClosed) return;

    result.fold(
      (failure) => emit(ConversationsError(failure.message.toString())),
      (conversations) => emit(ConversationsLoaded(conversations)),
    );
  }
}