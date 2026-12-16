import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:quizz_app/util/constans/colors.dart';
import 'package:quizz_app/util/constans/sizes.dart';

class CimageRounded extends StatelessWidget {
  const CimageRounded({
    super.key,
    this.width = 366,
    this.height = 253,
    required this.imageUrl,
    this.applyImageRadius = true,
    this.border,
    this.backgroundColor = Ccolors.light,
    this.fit = BoxFit.cover,
    this.padding,
    this.isNetworkImage = true,
    this.onPressed,
    this.borderRadius = Csizes.borderRadiusXl,
  });

  final double? width, height;
  final String imageUrl;
  final bool applyImageRadius;
  final BoxBorder? border;
  final Color backgroundColor;
  final BoxFit? fit;
  final EdgeInsetsGeometry? padding;
  final bool isNetworkImage;
  final VoidCallback? onPressed;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final isNetworkImage = imageUrl.startsWith('http');

    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: height,
        width: width,
        padding: padding,
        decoration: BoxDecoration(
          border: border,
          color: backgroundColor,

          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: ClipRRect(
          borderRadius: applyImageRadius
              ? BorderRadius.circular(borderRadius)
              : BorderRadius.zero,
          child: isNetworkImage
              ? CachedNetworkImage(
                  imageUrl: imageUrl,
                  fit: fit,
                  errorWidget: (context, url, error) {
                    // debugPrint('gagal load image: $url, error: $error');
                    return Container(
                      color: Ccolors.grey.withOpacity(0.3),
                      child: const Icon(
                        Icons.image_not_supported_outlined,
                        color: Colors.white70,
                      ),
                    );
                  },
                  placeholder: (context, url) => Center(
                    child: SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Ccolors.primary,
                      ),
                    ),
                  ),
                )
              : Image.asset(imageUrl, fit: fit),
        ),
      ),
    );
  }
}