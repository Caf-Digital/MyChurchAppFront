import 'package:church_app/core/constants/assets.dart';
import 'package:church_app/core/constants/colors.dart';
import 'package:flutter/material.dart';

class PreachingCard extends StatelessWidget {
  final String title;
  final String description;
  final String buttonText;
  final String type; // son, video, article
  final VoidCallback onAction;

  PreachingCard({
    super.key,
    required this.title,
    required this.description,
    required this.buttonText,
    required this.type,
    required this.onAction,
  });

  final Map<String, String> typeImages = {
    "son": ChurchAppAssets.audio,
    "video": ChurchAppAssets.video,
    "article": ChurchAppAssets.article,
  };

  @override
  Widget build(BuildContext context) {
    final image = typeImages[type] ?? ChurchAppAssets.article;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          Image.asset(image, width: 40, height: 28,),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(description, style: const TextStyle(fontSize: 13)),
                const SizedBox(height: 8),
                GestureDetector(
                  onTap: onAction,
                  child: Text(
                    buttonText,
                    style: TextStyle(
                      color: AppColors.secondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
