import 'package:flutter/material.dart';
import 'package:nabd/core/colors/constant_colors.dart';
import 'package:nabd/core/images/constant_images.dart';
import 'package:nabd/core/variables/constant_variables.dart';

/// Cut-out portrait standing on a pale mint ground.
class DoctorPhoto extends StatelessWidget {
  final int image;
  final double zoom;
  final double topSpace;
  const DoctorPhoto({
    super.key,
    required this.image,
    this.zoom = 1,
    this.topSpace = 0,
  });

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: ConstantColors.secondaryColor,
      child: Padding(
        padding: EdgeInsets.only(top: topSpace),
        child: ClipRect(
          child: Transform.scale(
            scale: zoom,
            alignment: Alignment.topCenter,
            child: Image.asset(
              // 3 means the doctor has not picked a photo yet.
              ConstantVariables.profileimagesList[image != 3 ? image : 0],
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
              width: double.infinity,
              height: double.infinity,
              filterQuality: FilterQuality.medium,
              excludeFromSemantics: true,
            ),
          ),
        ),
      ),
    );
  }
}

/// Round version for lists and headers. With [isGuest] an [image] of 3 shows
/// the anonymous visitor silhouette.
class PersonAvatar extends StatelessWidget {
  final int image;
  final double size;
  final bool isGuest;
  const PersonAvatar({
    super.key,
    required this.image,
    required this.size,
    this.isGuest = false,
  });

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: SizedBox.square(
        dimension: size,
        child:
            isGuest && image == 3
                ? ColoredBox(
                  color: ConstantColors.secondaryColor,
                  child: Padding(
                    padding: EdgeInsets.only(top: size * 0.22),
                    child: Image.asset(
                      ConstantImages.guest,
                      color: ConstantColors.link,
                      cacheWidth: 240,
                      excludeFromSemantics: true,
                    ),
                  ),
                )
                : DoctorPhoto(image: image, zoom: 1.5, topSpace: size * 0.08),
      ),
    );
  }
}
