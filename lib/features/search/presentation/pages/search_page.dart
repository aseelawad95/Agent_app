import 'package:agent_app/common/widgets/custom_text.dart';
import 'package:agent_app/features/property/presentation/bloc/getproperty/getproperty_cubit.dart';
import 'package:agent_app/features/search/presentation/widgets/listing_type.dart';
import 'package:agent_app/service_locator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: CustomScrollView(
            slivers: [
               SliverToBoxAdapter(
                child:  CustomText(
                text: "Find Your Property",
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
               ),
              SliverToBoxAdapter(
                child: BlocProvider(
                  create: (_) => sl<GetPropertyCubit>()..getAllProperties(),
                  child: ListingType(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
