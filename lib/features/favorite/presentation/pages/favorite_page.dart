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
  String? userId;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUserId();
  }

  Future<void> _loadUserId() async {
    final id = await TokenHelper.getUserId();

    setState(() {
      userId = id;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.maybePop(context),
          icon: Icon(CupertinoIcons.arrow_left),
        ),
        title: CustomText(
          text: "Favorites",
          color: Colors.black,
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 20, right: 20),
          child: isLoading
              ? const Center(child: CircularProgressIndicator())
              : userId == null
              ? const Center(child: Text("User not logged in"))
              : CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          BlocProvider(
                            create: (_) =>
                                sl<GetFavoriteUserCubit>()
                                  ..getFavoritesByUserId(userId!),
                            child: FavoriteListWidget(userId: userId!),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
