import 'package:agent_app/common/widgets/custom_text.dart';
import 'package:agent_app/core/helper_function/responsive_extension.dart';
import 'package:agent_app/features/property/presentation/bloc/getproperty/getproperty_cubit.dart';
import 'package:agent_app/features/property/presentation/pages/property_list_page.dart';
import 'package:agent_app/service_locator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final GetPropertyCubit _propertyCubit;

  @override
  void initState() {
    super.initState();
    _propertyCubit = sl<GetPropertyCubit>()..getAllProperties();
  }

  @override
  void dispose() {
    _propertyCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(context.md),
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: CustomText(
                  text: 'All Properties',
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                  fontSize: context.sp(18),
                ),
              ),
              SliverToBoxAdapter(
                child: SizedBox(
                  height: context.h(20),
                ), 
              ),
              BlocProvider.value(
                value: _propertyCubit,
                child: const PropertyListPage(asSliver: true),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
