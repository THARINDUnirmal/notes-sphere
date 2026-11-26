import 'package:flutter/material.dart';
import 'package:notes_sphere/utils/app_constants.dart';
import 'package:notes_sphere/utils/app_text_styles.dart';
import 'package:notes_sphere/utils/colors.dart';

class AllNotesListCard extends StatelessWidget {
  final String title;
  final String cardContent;
  final Future Function() methordToUpdate;
  final Future Function() methordToDelete;
  const AllNotesListCard({super.key, required this.title, required this.cardContent, required this.methordToUpdate, required this.methordToDelete});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(15),
    width: MediaQuery.of(context).size.width * .45,
    decoration: BoxDecoration(color: AppColor.kCardColor, borderRadius: BorderRadius.circular(AppConstants.cardRadius), border: Border.all(color: AppColor.kBorderColor)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        const Icon(Icons.sticky_note_2_rounded, color: AppColor.kFaBuColor, size: 19),
        const Spacer(),
        IconButton(visualDensity: VisualDensity.compact, onPressed: methordToUpdate, icon: const Icon(Icons.edit_rounded, size: 18, color: AppColor.kMutedColor)),
        IconButton(visualDensity: VisualDensity.compact, onPressed: methordToDelete, icon: const Icon(Icons.delete_outline_rounded, size: 18, color: Color(0xFFFF718B))),
      ]),
      const SizedBox(height: 8),
      Text(title, style: AppTextStyles.appSubTitle.copyWith(fontSize: 17), maxLines: 2, overflow: TextOverflow.ellipsis),
      const SizedBox(height: 9),
      Expanded(child: Text(cardContent, style: AppTextStyles.appSmallDescription.copyWith(color: AppColor.kMutedColor), maxLines: 7, overflow: TextOverflow.ellipsis)),
    ]),
  );
}
