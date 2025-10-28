import 'package:base_app/api/endpoints.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class AppNetworkImage extends StatelessWidget {
  final String url;
  final double? width, height;

  const AppNetworkImage({
    super.key,
    required this.url,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: url.isNotEmpty ? '${Endpoints.themoviedbImageUrl}$url' : 'https://via.placeholder.com/150',
      fit: BoxFit.cover,
      width: width,
      height: height,
      fadeInDuration: const Duration(milliseconds: 100),
      errorWidget: (context, url, error) => const Icon(Icons.error),
      placeholderFadeInDuration: const Duration(milliseconds: 100),
      placeholder: (context, url) => Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        direction: ShimmerDirection.ltr,
        child: Container(
          color: Colors.white,
        ),
      ),
    );
  }
}
