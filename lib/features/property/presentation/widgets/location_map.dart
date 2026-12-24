import 'package:agent_app/common/widgets/custom_text.dart';
import 'package:agent_app/core/constants/app_colors.dart';
import 'package:agent_app/core/helper_function/responsive_extension.dart';
import 'package:agent_app/features/property/domain/entities/location.dart';
import 'package:agent_app/features/property/presentation/widgets/circle_icon_button.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class LocationMapScreen extends StatelessWidget {
  const LocationMapScreen({super.key, required this.location});

  final Location location;

  LatLng get _position => LatLng(location.latitude, location.longitude);

  Future<void> _openInGoogleMaps(BuildContext context) async {
    final uri = Uri.https('www.google.com', '/maps/search/', {
      'api': '1',
      'query': '${location.latitude},${location.longitude}',
    });

    var opened = false;
    try {
      opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (e) {
      debugPrint('Could not open maps: $e');
    }

    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open Google Maps')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: CameraPosition(target: _position, zoom: 16),
            markers: {
              Marker(
                markerId: const MarkerId('property_location'),
                position: _position,
                infoWindow: InfoWindow(
                  title: location.city,
                  snippet: location.street,
                ),
              ),
            },
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.all(context.md),
              child: CircleIconButton(
                icon: Icons.arrow_back,
                color: Colors.black,
                backgroundColor: Colors.white,
                onTap: () => Navigator.pop(context),
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _buildBottomSheet(context),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomSheet(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(context.md),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(context.r(24)),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              text: '${location.street}, ${location.buildingNo}',
              fontSize: context.sp(15),
              fontWeight: FontWeight.w700,
            ),
            SizedBox(height: context.xs),
            CustomText(
              text: '${location.city}, ${location.country}',
              fontSize: context.sp(13),
              color: Colors.grey,
            ),
            SizedBox(height: context.md),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _openInGoogleMaps(context),
                icon: Icon(
                  Icons.directions,
                  color: Colors.white,
                  size: context.r(20),
                ),
                label: CustomText(
                  text: 'Get Directions',
                  fontSize: context.sp(14),
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                  padding: EdgeInsets.symmetric(vertical: context.h(14)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(context.fieldRadius),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}