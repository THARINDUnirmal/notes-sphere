import 'package:flutter/material.dart';
import 'package:notes_sphere/utils/app_constants.dart';
import 'package:notes_sphere/utils/app_text_styles.dart';
import 'package:notes_sphere/utils/colors.dart';

class NotesTodosCard extends StatelessWidget {
  final String cardTitle;
  final String noOFNoteOrTodos;
  final IconData cardIcon;
  const NotesTodosCard({super.key, required this.cardTitle, required this.noOFNoteOrTodos, required this.cardIcon});

  @override
  Widget build(BuildContext context) => Container(
    width: MediaQuery.of(context).size.width * .44,
    constraints: const BoxConstraints(minHeight: 150),
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(color: AppColor.kCardColor, borderRadius: BorderRadius.circular(AppConstants.cardRadius), border: Border.all(color: AppColor.kBorderColor)),
    child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(width: 44, height: 44, decoration: BoxDecoration(gradient: AppColor.primaryGradientColor, borderRadius: BorderRadius.circular(15)), child: Icon(cardIcon, color: Colors.white, size: 23)),
      const SizedBox(height: 16),
      Text(cardTitle, style: AppTextStyles.appLaegeDescription.copyWith(fontSize: 16, fontWeight: FontWeight.w700)),
      const SizedBox(height: 5),
      Text(noOFNoteOrTodos, style: AppTextStyles.appSmallDescription),
    ]),
  );
}
