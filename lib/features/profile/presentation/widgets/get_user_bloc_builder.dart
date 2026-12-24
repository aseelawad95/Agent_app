import 'package:agent_app/common/widgets/custom_text.dart';
import 'package:agent_app/core/helper_function/responsive_extension.dart';
import 'package:agent_app/features/profile/presentation/bloc/get_userby_id/get_userby_id_cubit.dart';
import 'package:agent_app/features/profile/presentation/widgets/profile_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GetUserBlocBuilderBody extends StatelessWidget {
  const GetUserBlocBuilderBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetUserbyIdCubit, GetUserbyIdState>(
      builder: (context, state) {
        if (state is GetUserByIdLoading) {
          return SizedBox(
            height: context.h(200),
            child: const Center(child: CircularProgressIndicator()),
          );
        }
        if (state is GetUserByIdError) {
          debugPrint('Error loading user data: ${state.message}');
          return SizedBox(
            height: context.h(200),
            child: Center(
              child: CustomText(
                text: state.message,
                fontSize: context.sp(14),
                color: Colors.red,
              ),
            ),
          );
        }
        if (state is GetUserByIdLoaded) {
          return ProfileHeader(
            name: state.user.userName,
            email: state.user.email,
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}