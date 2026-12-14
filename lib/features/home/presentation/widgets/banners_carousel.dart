import 'dart:async';

import 'package:flutter/material.dart';

import '../../data/models/banner_model.dart';
import 'banner_card.dart';
import 'carousel_indicator.dart';

class BannersCarousel extends StatefulWidget {
  const BannersCarousel({super.key, required this.banners, this.onBannerTap});

  final List<BannerModel> banners;
  final ValueChanged<BannerModel>? onBannerTap;

  @override
  State<BannersCarousel> createState() => _BannersCarouselState();
}

class _BannersCarouselState extends State<BannersCarousel> {
  static const _autoPlayEvery = Duration(seconds: 4);

  final _controller = PageController(viewportFraction: 0.9);
  Timer? _timer;
  int _index = 0;

  @override
  void initState() {
    super.initState();
    _startAutoPlay();
  }

  @override
  void didUpdateWidget(covariant BannersCarousel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.banners.length != widget.banners.length) {
      _timer?.cancel();
      _index = 0;
      _startAutoPlay();
    }
  }

  void _startAutoPlay() {
    if (widget.banners.length < 2) return;
    _timer = Timer.periodic(_autoPlayEvery, (_) {
      if (!_controller.hasClients) return;
      _controller.animateToPage(
        (_index + 1) % widget.banners.length,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOutCubic,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 190,
          child: PageView.builder(
            controller: _controller,
            itemCount: widget.banners.length,
            onPageChanged: (i) => setState(() => _index = i),
            itemBuilder: (_, i) {
              final banner = widget.banners[i];
              return BannerCard(
                banner: banner,
                onTap: () => widget.onBannerTap?.call(banner),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        CarouselIndicator(count: widget.banners.length, index: _index),
      ],
    );
  }
}
