import 'dart:async';

import 'package:agent_app/common/widgets/custom_search.dart';
import 'package:agent_app/core/helper_function/responsive_extension.dart';
import 'package:agent_app/features/property/presentation/bloc/getproperty/getproperty_cubit.dart';
import 'package:agent_app/features/property/presentation/pages/property_list_page.dart';
import 'package:agent_app/features/search/presentation/widgets/show_property_filter_sheet.dart';
import 'package:agent_app/service_locator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PropertySearchPage extends StatefulWidget {
  const PropertySearchPage({super.key, this.openFilterOnStart = false});

  final bool openFilterOnStart;

  @override
  State<PropertySearchPage> createState() => _PropertySearchPageState();
}

class _PropertySearchPageState extends State<PropertySearchPage> {
  final _searchController = TextEditingController();
  late final GetPropertyCubit _propertyCubit;
  BuildContext? _filterContext;
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _propertyCubit = sl<GetPropertyCubit>()..getAllProperties();

    if (widget.openFilterOnStart) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _filterContext != null) {
          showPropertyFilterSheet(_filterContext!);
        }
      });
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    _propertyCubit.close();
    super.dispose();
  }

  void _onChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), () {
      final keyword = value.trim();
      keyword.isEmpty
          ? _propertyCubit.getAllProperties()
          : _propertyCubit.searchByKeyword(keyword);
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _propertyCubit,
      child: Builder(
        builder: (context) {
          _filterContext = context;

          return Scaffold(
            backgroundColor: Colors.white,
            appBar: _buildAppBar(context),
            body: Padding(
              padding: EdgeInsets.all(context.md),
              child: const PropertyListPage(
                shrinkWrap: false,
                physics: AlwaysScrollableScrollPhysics(),
              ),
            ),
          );
        },
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      toolbarHeight: context.h(85),
      titleSpacing: 0,
      title: Padding(
        padding: EdgeInsets.only(top: context.h(12), right: context.sm),
        child: Row(
          children: [
            Expanded(
              child: SearchField(
                controller: _searchController,
                onChanged: _onChanged,
                hintText: 'Search properties...',
              ),
            ),
            IconButton(
              icon: Icon(Icons.filter_list, size: context.r(24)),
              onPressed: () => showPropertyFilterSheet(context),
            ),
          ],
        ),
      ),
    );
  }
}