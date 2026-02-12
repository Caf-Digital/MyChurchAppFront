import 'package:church_app/features/home/today/details/annoucement/announcement_card.dart';
import 'package:flutter/material.dart';

class AnnouncementList extends StatelessWidget {
  final List<String> announcements;

  const AnnouncementList({
    super.key,
    required this.announcements,
  });

  double _calculateHeight(BuildContext context) {
    final TextStyle style = Theme.of(context).textTheme.bodyMedium!;

    double maxHeight = 0;

    for (var text in announcements) {
      final textPainter = TextPainter(
        text: TextSpan(text: text, style: style),
        maxLines: null,
        textDirection: TextDirection.ltr,
      );

      textPainter.layout(maxWidth: MediaQuery.of(context).size.width * 0.8);

      maxHeight = textPainter.height > maxHeight
          ? textPainter.height
          : maxHeight;
    }

    return maxHeight + 120; 
    // 120 = espace pour padding + boutons
  }

  @override
  Widget build(BuildContext context) {
    final dynamicHeight = _calculateHeight(context);

    return SizedBox(
      height: dynamicHeight,
      child: PageView.builder(
        itemCount: announcements.length,
        controller: PageController(viewportFraction: 0.95),
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: AnnouncementCard(
              announcement: announcements[index],
              onParticipate: () {},
              onRemind: () {},
            ),
          );
        },
      ),
    );
  }
}
