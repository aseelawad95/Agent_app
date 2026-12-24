import 'package:agent_app/common/widgets/custom_text.dart';
import 'package:agent_app/core/helper_function/responsive_extension.dart';
import 'package:agent_app/core/helper_function/token_helper.dart';
import 'package:agent_app/features/favorite/presentation/bloc/getFavoriteUser/get_favorite_user_cubit.dart';
import 'package:agent_app/features/favorite/presentation/widgets/favorite_list_widget.dart';
import 'package:agent_app/service_locator.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavoritePage extends StatefulWidget {
  const FavoritePage({super.key});

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  String? _userId;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUserId();
  }

  Future<void> _loadUserId() async {
    final id = await TokenHelper.getUserId();
    if (!mounted) return;
    setState(() {
      _userId = id;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          onPressed: () => Navigator.maybePop(context),
          icon: Icon(CupertinoIcons.arrow_left, size: context.r(24)),
        ),
        title: CustomText(
          text: 'Favorites',
          color: Colors.black,
          fontWeight: FontWeight.bold,
          fontSize: context.sp(20),
        ),
      ),
      body: SafeArea(child: _buildBody()),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    final userId = _userId;
    if (userId == null) {
      return const Center(child: Text('User not logged in'));
    }

    return BlocProvider(
      create: (_) => sl<GetFavoriteUserCubit>()..getFavoritesByUserId(userId),
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: context.w(20)),
        child: FavoriteListWidget(userId: userId),
      ),
    );
  }
}