import 'package:agent_app/core/helper_function/responsive_extension.dart';
import 'package:agent_app/core/helper_function/shared_prefs.dart';
import 'package:agent_app/core/helper_function/token_helper.dart';
import 'package:agent_app/features/auth/presentation/pages/login_page.dart';
import 'package:agent_app/features/favorite/presentation/pages/favorite_page.dart';
import 'package:agent_app/features/profile/presentation/bloc/editUser/edit_user_cubit.dart';
import 'package:agent_app/features/profile/presentation/bloc/get_userby_id/get_userby_id_cubit.dart';
import 'package:agent_app/features/profile/presentation/widgets/account_status_card.dart';
import 'package:agent_app/features/profile/presentation/widgets/edit_profile_card.dart';
import 'package:agent_app/features/profile/presentation/widgets/get_user_bloc_builder.dart';
import 'package:agent_app/features/profile/presentation/widgets/logout_button.dart';
import 'package:agent_app/features/profile/presentation/widgets/menu_card.dart';
import 'package:agent_app/service_locator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();

  String? _userId;
  bool _isLoading = true;
  bool _isAccountActive = true;

  @override
  void initState() {
    super.initState();
    _loadUserId();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _loadUserId() async {
    final id = await TokenHelper.getUserId();
    if (!mounted) return;
    setState(() {
      _userId = id;
      _isLoading = false;
    });
  }

  Future<void> _onLogout(BuildContext context) async {
  await SharedPrefsHelper.instance.clear();

  if (!context.mounted) return;

  Navigator.of(context, rootNavigator: true).pushAndRemoveUntil(
    MaterialPageRoute(builder: (_) => const LoginPage()),
    (route) => false,
  );
}

  void _onUpdate(BuildContext context, String userId) {
    final userState = context.read<GetUserbyIdCubit>().state;
    if (userState is! GetUserByIdLoaded) return;

    final name = _nameController.text.trim();
    final email = _emailController.text.trim();

    if (name.isEmpty || email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('الاسم والإيميل مطلوبين')),
      );
      return;
    }

    context.read<EditUserCubit>().editUser(
          userId: userId,
          userName: name,
          email: email,
          phoneNumber: userState.user.phoneNumber,
        );
  }

  void _openFavorites(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const FavoritePage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(child: _buildBody()),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    final userId = _userId;
    if (userId == null) {
      return const Center(child: Text('User not found'));
    }

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => sl<GetUserbyIdCubit>()..getUserById(userId),
        ),
        BlocProvider(create: (_) => sl<EditUserCubit>()),
      ],
      child: MultiBlocListener(
        listeners: [
          BlocListener<GetUserbyIdCubit, GetUserbyIdState>(
            listener: (context, state) {
              if (state is GetUserByIdLoaded) {
                _nameController.text = state.user.userName;
                _emailController.text = state.user.email;
              }
            },
          ),
          BlocListener<EditUserCubit, EditUserState>(
            listener: (context, state) {
              if (state is EditUserSuccess) {
                context
                    .read<GetUserbyIdCubit>()
                    .updateLocalUser(state.user.toEntity());
              }
            },
          ),
        ],
        child: Builder(
          builder: (context) => ListView(
            padding: EdgeInsets.symmetric(
              horizontal: context.md,
              vertical: context.lg,
            ),
            children: [
              const GetUserBlocBuilderBody(),
              SizedBox(height: context.lg),
              EditProfileCard(
                userId: userId,
                nameController: _nameController,
                emailController: _emailController,
                onUpdate: () => _onUpdate(context, userId),
              ),
              SizedBox(height: context.md),
              AccountStatusCard(
                isActive: _isAccountActive,
                onChanged: (value) => setState(() => _isAccountActive = value),
              ),
              SizedBox(height: context.md),
              MenuCard(
                icon: Icons.favorite,
                label: 'Favorites',
                onTap: () => _openFavorites(context),
              ),
              SizedBox(height: context.md),
              // const MenuCard(
              //   icon: Icons.credit_card_outlined,
              //   label: 'Payment Methods',
              // ),
              // SizedBox(height: context.md),
              const MenuCard(
                icon: Icons.settings_outlined,
                label: 'Settings',
              ),
              SizedBox(height: context.md),
              LogoutButton(onTap: () => _onLogout(context)),
            ],
          ),
        ),
      ),
    );
  }
}