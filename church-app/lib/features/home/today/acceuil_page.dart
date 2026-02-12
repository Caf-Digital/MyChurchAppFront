import 'package:church_app/core/widgets/text_item/medium_text.dart';
import 'package:church_app/core/widgets/text_item/semibold_title.dart';
import 'package:church_app/features/home/today/details/actuality/actuality_home_list.dart';
import 'package:church_app/features/home/today/details/actuality/preaching_card.dart';
import 'package:church_app/features/home/today/details/annoucement/anouncement_list.dart';
import 'package:church_app/features/home/today/details/verse_card.dart';
import 'package:flutter/material.dart';

class AcceuilPage extends StatefulWidget {
  final String userName;

  const AcceuilPage({super.key, required this.userName});

  @override
  State<AcceuilPage> createState() => _AcceuilPageState();
}

class _AcceuilPageState extends State<AcceuilPage> {
  final ScrollController _outerController = ScrollController();

  final List<String> announcements = [
    "Besoin immédiat de bénévoles au Centre A pour aider à la distribution suite à l'incident.",
    "Collecte spéciale ce dimanche après le culte.",
  ];

  final List<PreachingCard> actualities = [
    PreachingCard(
      title: "Prédication du Dimanche",
      description: "Écoutez ou lisez le résumé du message.",
      buttonText: "ECOUTER",
      type: "son",
      onAction: () {},
    ),
    PreachingCard(
      title: "Nouvelle vidéo",
      description: "Regardez la dernière prédication.",
      buttonText: "REGARDER",
      type: "son",
      onAction: () {},
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return NestedScrollView(
      controller: _outerController,
      headerSliverBuilder: (context, innerBoxIsScrolled) {
        return [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MediumText(
                    text: "Bonjour, ${widget.userName}",
                    size: 24,
                  ),
                  const SizedBox(height: 16),
                  const VerseCard(
                    verse:
                        "The Lord is close to the brokenheartedand saves those who are crushed in spirit.",
                    reference: "Psalms 34:18",
                  ),
                  const SizedBox(height: 25),
                  Row( 
                    mainAxisAlignment: MainAxisAlignment.start, 
                    children: [ 
                      Container(
                        margin: EdgeInsets.only(right: 8) ,
                        width: 8,
                        height: 8,
                        decoration: 
                        BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.red,
                          ),
                        ), 
                      const SemiboldTitle(title: "Les annonces importantes", size: 16), 
                    ], 
                  ),
                  const SizedBox(height: 12),
                  AnnouncementList(announcements: announcements),
                  const SizedBox(height: 25),
                  const SemiboldTitle(
                    title: "Actualité de l'église",
                    size: 16,
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ),
        ];
      },

      /// 🔥 Partie qui peut prendre tout l'écran
      body: ActualityHomeList(
        actualities: actualities,
        expandOnScroll: true,
      ),
    );
  }
}
