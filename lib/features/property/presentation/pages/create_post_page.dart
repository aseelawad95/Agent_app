// import 'dart:io';

// import 'package:agent_app/common/button/button_cubit.dart';
// import 'package:agent_app/common/widgets/basic_app_button.dart';
// import 'package:agent_app/common/widgets/custom_image_picker.dart';
// import 'package:agent_app/common/widgets/custom_text.dart';
// import 'package:agent_app/common/widgets/custom_textfield.dart';
// import 'package:agent_app/core/helper_function/responsive_extension.dart';
// import 'package:agent_app/core/helper_function/token_helper.dart';
// import 'package:agent_app/features/location/presentation/bloc/getlocation/getlocation_cubit.dart';
// import 'package:agent_app/features/property/domain/entities/create_property.dart';
// import 'package:agent_app/features/property/domain/entities/location.dart';
// import 'package:agent_app/features/property/domain/usecase/create_property_usecase.dart';
// import 'package:agent_app/features/property/presentation/widgets/custom_dropdown_textdield.dart';
// import 'package:agent_app/features/property/presentation/widgets/location_bloc.dart';
// import 'package:agent_app/features/property/presentation/widgets/property_type_bloc.dart';
// import 'package:agent_app/features/propertyType/domain/entities/property_type.dart';
// import 'package:agent_app/features/propertyType/presentation/bloc/property_type_cubit.dart';
// import 'package:agent_app/service_locator.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// class CreatePostPage extends StatefulWidget {
//   const CreatePostPage({super.key});

//   @override
//   State<CreatePostPage> createState() => _CreatePostPageState();
// }

// class _CreatePostPageState extends State<CreatePostPage> {
//   final _titleController = TextEditingController();
//   final _bedroomsController = TextEditingController();
//   final _bathroomsController = TextEditingController();
//   final _areaController = TextEditingController();
//   final _priceController = TextEditingController();
//   final _ownerNumberController = TextEditingController();
//   final _descriptionController = TextEditingController();

//   List<File> _selectedImages = [];
//   PropertyType? _selectedPropertyType;
//   Location? _selectedLocation;
//   String? _listingType;
//   String? _userId;
//   int _formVersion = 0;

//   @override
//   void initState() {
//     super.initState();
//     _loadUserId();
//   }

//   @override
//   void dispose() {
//     _titleController.dispose();
//     _bedroomsController.dispose();
//     _bathroomsController.dispose();
//     _areaController.dispose();
//     _priceController.dispose();
//     _ownerNumberController.dispose();
//     _descriptionController.dispose();
//     super.dispose();
//   }

//   Future<void> _loadUserId() async {
//     final id = await TokenHelper.getUserId();
//     if (!mounted) return;
//     setState(() => _userId = id);
//   }

//   void _showMessage(String message) {
//     ScaffoldMessenger.of(context)
//         .showSnackBar(SnackBar(content: Text(message)));
//   }

//   void _resetForm() {
//     _titleController.clear();
//     _bedroomsController.clear();
//     _bathroomsController.clear();
//     _areaController.clear();
//     _priceController.clear();
//     _ownerNumberController.clear();
//     _descriptionController.clear();

//     setState(() {
//       _selectedImages = [];
//       _selectedPropertyType = null;
//       _selectedLocation = null;
//       _listingType = null;
//       _formVersion++;
//     });
//   }

//   void _onCreatePressed() {
//     final userId = _userId;
//     if (userId == null) {
//       _showMessage('الرجاء تسجيل الدخول');
//       return;
//     }

//     final propertyType = _selectedPropertyType;
//     final location = _selectedLocation;
//     final listingType = _listingType;
//     if (propertyType == null || location == null || listingType == null) {
//       _showMessage('الرجاء اختيار نوع الإعلان ونوع العقار والموقع');
//       return;
//     }

//     final title = _titleController.text.trim();
//     final description = _descriptionController.text.trim();
//     final bedrooms = int.tryParse(_bedroomsController.text.trim());
//     final bathrooms = int.tryParse(_bathroomsController.text.trim());
//     final area = int.tryParse(_areaController.text.trim());
//     final price = double.tryParse(_priceController.text.trim());
//     final phone = int.tryParse(_ownerNumberController.text.trim());

//     if (title.isEmpty ||
//         description.isEmpty ||
//         bedrooms == null ||
//         bathrooms == null ||
//         area == null ||
//         price == null ||
//         phone == null) {
//       _showMessage('الرجاء تعبئة كل الحقول بشكل صحيح');
//       return;
//     }

//     context.read<ButtonCubit>().excute(
//           usecase: sl<CreatePropertyUseCase>(),
//           params: CreatePropertyParams(
//             ownerId: userId,
//             translations: [
//               for (final language in ['ar', 'en'])
//                 TranslationParam(
//                   language: language,
//                   title: title,
//                   description: description,
//                 ),
//             ],
//             bedrooms: bedrooms,
//             bathrooms: bathrooms,
//             area: area,
//             price: price,
//             ownerPhone: phone,
//             listingType: listingType,
//             images: _selectedImages.map((image) => image.path).toList(),
//             propertyTypeId: propertyType.id,
//             locationId: location.id,
//           ),
//         );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final gap = SizedBox(height: context.h(10));

//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: BlocListener<ButtonCubit, ButtonState>(
//           listener: (context, state) {
//             if (state is ButtonSuccessState) {
//               _resetForm();
//               _showMessage('تم إنشاء العقار بنجاح');
//             }
//             if (state is ButtonFailureState) {
//               _showMessage(state.errorMessage);
//             }
//           },
//           child: SingleChildScrollView(
//             padding: EdgeInsets.all(context.w(20)),
//             child: Column(
//               key: ValueKey(_formVersion),
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 CustomText(
//                   text: 'Create Post',
//                   fontSize: context.sp(20),
//                   fontWeight: FontWeight.bold,
//                   color: Colors.black,
//                 ),
//                 gap,
//                 _buildField(_titleController, 'Title', CupertinoIcons.textformat,TextInputType.text),
//                 gap,
//                 _buildField(_bedroomsController, 'Bedrooms', CupertinoIcons.bed_double,TextInputType.number),
//                 gap,
//                 _buildField(_bathroomsController, 'Bathrooms', CupertinoIcons.drop,TextInputType.number),
//                 gap,
//                 _buildField(_areaController, 'Area', CupertinoIcons.arrow_up_left_arrow_down_right,TextInputType.number),
//                 gap,
//                 _buildField(_priceController, 'Price', CupertinoIcons.money_dollar,TextInputType.number),
//                 gap,
//                 _buildField(_ownerNumberController, 'Owner Number', CupertinoIcons.phone,TextInputType.phone),
//                 gap,
//                 CustomDropDownTextField(
//                   hintText: 'Listing Type',
//                   icon: CupertinoIcons.keyboard,
//                   items: const ['Rent', 'Sale'],
//                   onChanged: (value) => _listingType = value,
//                 ),
//                 gap,
//                 BlocProvider(
//                   create: (_) => sl<PropertyTypeCubit>()..getAllPropertyTypes(),
//                   child: ProperyTypeBlocListener(
//                     onSelected: (type) => _selectedPropertyType = type,
//                   ),
//                 ),
//                 gap,
//                 BlocProvider(
//                   create: (_) => sl<GetlocationCubit>()..getAllLocations(),
//                   child: LocationBlocBuilder(
//                     onSelected: (location) => _selectedLocation = location,
//                   ),
//                 ),
//                 gap,
//                 CustomTextField(
//                   controller: _descriptionController,
//                   hintText: 'Description',
//                   isPassword: false,
//                   height: context.h(100),
//                   isDescription: true,
//                 ),
//                 gap,
//                 CustomMultiImagePicker(
//                   initialImages: _selectedImages,
//                   label: 'Property Images',
//                   maxImages: 10,
//                   onImagesPicked: (images) =>
//                       setState(() => _selectedImages = images),
//                 ),
//                 SizedBox(height: context.h(20)),
//                 BasicAppButton(
//                   title: 'Create Post',
//                   onPressed: _onCreatePressed,
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildField(
//     TextEditingController controller,
//     String hint,
//     IconData icon,
//     TextInputType? keyboardType,
//   ) {
//     return CustomTextField(
//       keyboardType: keyboardType,
//       controller: controller,
//       hintText: hint,
//       isPassword: false,
//       icon: icon,
//     );
//   }
// }