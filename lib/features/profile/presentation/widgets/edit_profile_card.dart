import 'package:agent_app/common/widgets/basic_app_button.dart';
import 'package:agent_app/common/widgets/custom_text.dart';
import 'package:agent_app/core/constants/app_colors.dart';
import 'package:agent_app/core/helper_function/responsive_extension.dart';
import 'package:agent_app/features/profile/presentation/bloc/editUser/edit_user_cubit.dart';
import 'package:agent_app/features/profile/presentation/bloc/get_userby_id/get_userby_id_cubit.dart';
import 'package:agent_app/features/profile/presentation/widgets/app_text_field.dart';
import 'package:agent_app/features/profile/presentation/widgets/surface_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EditProfileCard extends StatelessWidget {
  const EditProfileCard({
    super.key,
    required this.userId,
    required this.nameController,
    required this.emailController,
    required this.onUpdate,
  });

  final String userId;
  final TextEditingController nameController;
  final TextEditingController emailController;
  final VoidCallback onUpdate;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      child: BlocConsumer<EditUserCubit, EditUserState>(
        listener: _onStateChanged,
        builder: (context, state) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: 'Edit Profile',
                fontSize: context.sp(17),
                fontWeight: FontWeight.w700,
                color: AppColors.primaryText,
              ),
              SizedBox(height: context.md),
              _buildLabel(context, 'Full Name'),
              SizedBox(height: context.xs),
              AppTextField(controller: nameController),
              SizedBox(height: context.md),
              _buildLabel(context, 'Email Address'),
              SizedBox(height: context.xs),
              AppTextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
              ),
              SizedBox(height: context.lg),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: state is EditUserLoading
                    ? _buildLoading(context)
                    : BasicAppButton(
                        key: const ValueKey('button'),
                        height: context.h(50),
                        title: 'Update Profile',
                        onPressed: onUpdate,
                      ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _onStateChanged(BuildContext context, EditUserState state) {
    if (state is EditUserError) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(state.message)));
    }
    if (state is EditUserSuccess) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تم التعديل بنجاح ✅')),
      );
      context.read<GetUserbyIdCubit>().getUserById(userId);
    }
  }

  Widget _buildLabel(BuildContext context, String text) {
    return CustomText(
      text: text,
      fontSize: context.sp(12),
      fontWeight: FontWeight.w600,
      color: AppColors.primaryColor,
    );
  }

  Widget _buildLoading(BuildContext context) {
    return SizedBox(
      key: const ValueKey('loading'),
      height: context.h(50),
      child: Center(
        child: SizedBox(
          width: context.w(24),
          height: context.w(24),
          child: CircularProgressIndicator(
            strokeWidth: 2.5,
            color: AppColors.primaryColor,
          ),
        ),
      ),
    );
  }
}