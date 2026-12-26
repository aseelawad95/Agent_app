import 'package:agent_app/core/constants/app_colors.dart';
import 'package:agent_app/features/appointments/presentation/pages/appintment_page.dart';
import 'package:agent_app/features/create_post/presentation/pages/create_post_page.dart';
import 'package:agent_app/features/home/presentation/pages/home_page.dart';
import 'package:agent_app/features/message/domain/usecase/get_conversation_usecase.dart';
import 'package:agent_app/features/message/presentation/bloc/conversation/conversation_cubit.dart';
import 'package:agent_app/features/message/presentation/pages/conversation_page.dart';
import 'package:agent_app/features/profile/presentation/pages/profile_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Root extends StatefulWidget {
  const Root({super.key});

  @override
  State<Root> createState() => _RootState();
}

class _RootState extends State<Root> {
  late final PageController controller;
  late final ConversationsCubit conversationsCubit;
  int currentPage = 0;

  final List<Widget> screens = [
    HomePage(),
    AppointmentsPage(),
    const ConversationsPage(),
    CreatePostPage(),
    ProfilePage(),
  ];

  @override
  void initState() {
    super.initState();
    controller = PageController(initialPage: currentPage);
    conversationsCubit = ConversationsCubit(GetConversationsUseCase())
      ..loadConversations();
  }

  @override
  void dispose() {
    controller.dispose();
    conversationsCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: conversationsCubit,
      child: PopScope(
        canPop: false,
        child: Scaffold(
          body: PageView(
            physics: const NeverScrollableScrollPhysics(),
            controller: controller,
            children: screens,
          ),
          bottomNavigationBar:
              BlocBuilder<ConversationsCubit, ConversationState>(
            builder: (context, state) {
              final unread = state is ConversationsLoaded
                  ? state.conversations
                      .fold<int>(0, (sum, c) => sum + c.unreadCount)
                  : 0;

              return BottomNavigationBar(
                type: BottomNavigationBarType.fixed,
                backgroundColor: Colors.white,
                selectedItemColor: AppColors.primaryColor,
                unselectedItemColor: AppColors.textColor,
                currentIndex: currentPage,
                onTap: (index) {
                  setState(() {
                    currentPage = index;
                  });
                  controller.jumpToPage(index);
                  if (index == 2) conversationsCubit.loadConversations();
                },
                items: [
                  const BottomNavigationBarItem(
                    icon: Icon(Icons.home_outlined),
                    activeIcon: Icon(Icons.home_rounded),
                    label: 'Home',
                  ),
                  const BottomNavigationBarItem(
                    icon: Icon(Icons.calendar_month_outlined),
                    activeIcon: Icon(Icons.calendar_month_rounded),
                    label: 'Appointments',
                  ),
                  BottomNavigationBarItem(
                    icon: _badge(Icons.chat_bubble_outline_rounded, unread),
                    activeIcon: _badge(Icons.chat_bubble_rounded, unread),
                    label: 'Messages',
                  ),
                  const BottomNavigationBarItem(
                    icon: Icon(Icons.add_circle_outline_rounded),
                    activeIcon: Icon(Icons.add_circle_rounded),
                    label: 'Post',
                  ),
                  const BottomNavigationBarItem(
                    icon: Icon(Icons.person_outline_rounded),
                    activeIcon: Icon(Icons.person_rounded),
                    label: 'Profile',
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _badge(IconData icon, int count) {
    return Badge(
      isLabelVisible: count > 0,
      label: Text(count > 99 ? '99+' : '$count'),
      child: Icon(icon),
    );
  }
}