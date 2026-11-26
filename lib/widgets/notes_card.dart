import 'package:flutter/material.dart';
import 'package:notes_sphere/utils/app_constants.dart';
import 'package:notes_sphere/utils/app_text_styles.dart';
import 'package:notes_sphere/utils/colors.dart';

class NotesCard extends StatelessWidget {
  final String cardTiltle;
  final int noOfNotes;
  const NotesCard(
      {super.key, required this.cardTiltle, required this.noOfNotes});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(18),
        width: MediaQuery.of(context).size.width * .45,
        constraints: const BoxConstraints(minHeight: 132),
        decoration: BoxDecoration(
          gradient: LinearGradient(
              colors: [AppColor.kCardColor, AppColor.kCardColor.withBlue(55)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight),
          borderRadius: BorderRadius.circular(AppConstants.cardRadius),
          border: Border.all(color: AppColor.kBorderColor),
        ),
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                      color: AppColor.kFaBuColor.withOpacity(.16),
                      borderRadius: BorderRadius.circular(13)),
                  child: const Icon(Icons.folder_rounded,
                      color: AppColor.kFaBuColor, size: 21)),
              const SizedBox(height: 15),
              Text(cardTiltle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.appSubTitle.copyWith(fontSize: 17)),
              const SizedBox(height: 4),
              Text("$noOfNotes ${noOfNotes == 1 ? 'note' : 'notes'}",
                  style: AppTextStyles.appSmallDescription),
            ]),
      );
}
