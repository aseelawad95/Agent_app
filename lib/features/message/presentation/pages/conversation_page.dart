import 'package:agent_app/common/widgets/custom_text.dart';
import 'package:agent_app/core/constants/app_colors.dart';
import 'package:agent_app/core/helper_function/responsive_extension.dart';
import 'package:agent_app/features/message/domain/entities/conversation_entity.dart';
import 'package:agent_app/features/message/domain/usecase/get_conversation_usecase.dart';
import 'package:agent_app/features/message/presentation/bloc/conversation/conversation_cubit.dart';
import 'package:agent_app/features/message/presentation/pages/message_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ConversationsPage extends StatelessWidget {
  const ConversationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          ConversationsCubit(GetConversationsUseCase())..loadConversations(),
      child: Scaffold(
        backgroundColor: AppColors.thirdColor,
        appBar: AppBar(
          backgroundColor: AppColors.primaryColor,
          leading: Navigator.canPop(context)
              ? GestureDetector(
                  onTap: () => Navigator.maybePop(context),
                  child: const Icon(
                    CupertinoIcons.arrow_left,
                    color: Colors.white,
                  ),
                )
              : null,
          title: CustomText(
            text: 'Conversations',
            color: Colors.white,
            fontSize: context.sp(18),
            fontWeight: FontWeight.bold,
          ),
        ),
        body: BlocBuilder<ConversationsCubit, ConversationState>(
          builder: (context, state) {
            final cubit = context.read<ConversationsCubit>();

            if (state is ConversationsError) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CustomText(
                      text: state.message,
                      color: AppColors.dangerColor,
                      fontSize: context.sp(14),
                      fontWeight: FontWeight.normal,
                    ),
                    SizedBox(height: context.sm),
                    TextButton(
                      onPressed: cubit.loadConversations,
                      child: CustomText(
                        text: 'Try Again',
                        color: AppColors.primaryColor,
                        fontSize: context.sp(14),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              );
            }

            if (state is! ConversationsLoaded) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state.conversations.isEmpty) {
              return Center(
                child: CustomText(
                  text: 'No conversations yet',
                  color: AppColors.grayColor,
                  fontSize: context.sp(14),
                  fontWeight: FontWeight.normal,
                ),
              );
            }

            return RefreshIndicator(
              onRefresh: cubit.loadConversations,
              child: ListView.separated(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.symmetric(vertical: context.sm),
                itemCount: state.conversations.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (context, index) =>
                    _tile(context, state.conversations[index]),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _tile(BuildContext context, ConversationEntity c) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: context.md),
      leading: CircleAvatar(
        radius: context.r(22),
        backgroundColor: AppColors.primaryColor,
        child: Icon(Icons.person, color: Colors.white, size: context.r(22)),
      ),
      title: CustomText(
        text: c.otherUserName,
        color: AppColors.primaryColor,
        fontSize: context.sp(16),
        fontWeight: FontWeight.bold,
      ),
      subtitle: c.propertyId != null
          ? CustomText(
              text: 'Property #${c.propertyId}',
              color: AppColors.borderColor,
              fontSize: context.sp(13),
              fontWeight: FontWeight.normal,
            )
          : null,
      trailing: c.unreadCount > 0
          ? Badge(label: Text('${c.unreadCount}'))
          : null,
      onTap: () async {
        final cubit = context.read<ConversationsCubit>();
        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => MessagePage(
              conversationId: c.id,
              propertyId: c.propertyId ?? 0,
              receiverId: c.otherUserId,
              ownerName: c.otherUserName,
            ),
          ),
        );
        if (!cubit.isClosed) cubit.loadConversations();
      },
    );
  }
}