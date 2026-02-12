import 'package:church_app/features/home/today/details/actuality/preaching_card.dart';
import 'package:flutter/material.dart';

class ActualityHomeList extends StatelessWidget {
  final List<PreachingCard> actualities;
  final bool expandOnScroll;

  const ActualityHomeList({
    super.key,
    required this.actualities,
    this.expandOnScroll = false,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: actualities.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (_, index) {
        return actualities[index];
      },
    );
  }
}
