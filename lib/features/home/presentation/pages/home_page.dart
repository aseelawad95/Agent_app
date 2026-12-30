import 'package:agent_app/common/widgets/custom_search.dart';
import 'package:agent_app/common/widgets/custom_text.dart';
import 'package:agent_app/core/helper_function/responsive_extension.dart';
import 'package:agent_app/features/property/presentation/bloc/getproperty/getproperty_cubit.dart';
import 'package:agent_app/features/property/presentation/pages/property_list_page.dart';
import 'package:agent_app/features/propertyType/presentation/bloc/property_type_cubit.dart';
import 'package:agent_app/features/propertyType/presentation/widgets/container_widget.dart';
import 'package:agent_app/features/search/presentation/pages/property_search_page.dart';
import 'package:agent_app/features/search/presentation/widgets/show_property_filter_sheet.dart';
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

  void _openSearchPage() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const PropertySearchPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _propertyCubit,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              context.md,
              context.h(30), 
              context.md,
              context.md,
            ),
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(child: Builder(builder: _buildTopSection)),
                const PropertyListPage(asSliver: true),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTopSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSearchRow(context),
        SizedBox(height: context.h(20)),
        _buildTitle(context, 'Property Type'),
        SizedBox(height: context.h(10)),
        BlocProvider(
          create: (_) => sl<PropertyTypeCubit>()..getAllPropertyTypes(),
          child: ContainerWidget(),
        ),
        SizedBox(height: context.h(30)),
        _buildTitle(context, 'All Properties'),
        SizedBox(height: context.h(15)),
      ],
    );
  }

  Widget _buildSearchRow(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: SearchField(
            readOnly: true,
            onTap: _openSearchPage,
          ),
        ),
        IconButton(
          icon: Icon(Icons.filter_list, size: context.r(24)),
          onPressed: () => showPropertyFilterSheet(context),
        ),
      ],
    );
  }

  Widget _buildTitle(BuildContext context, String title) {
    return CustomText(
      text: title,
      color: Colors.black,
      fontSize: context.sp(18),
      fontWeight: FontWeight.bold,
    );
  }
}