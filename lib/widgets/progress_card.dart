import 'package:flutter/material.dart';
import 'package:notes_sphere/utils/app_constants.dart';
import 'package:notes_sphere/utils/app_text_styles.dart';
import 'package:notes_sphere/utils/colors.dart';

class ProgressCard extends StatelessWidget {
  final int totalTasks, completedTasks;
  const ProgressCard({super.key, required this.totalTasks, required this.completedTasks});

  @override
  Widget build(BuildContext context) {
    final progress = totalTasks > 0 ? (completedTasks / totalTasks).clamp(0.0, 1.0) : 0.0;
    return Container(
      padding: const EdgeInsets.all(20), width: double.infinity,
      decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF211D45), Color(0xFF172B40)], begin: Alignment.topLeft, end: Alignment.bottomRight), borderRadius: BorderRadius.circular(AppConstants.cardRadius), border: Border.all(color: AppColor.kBorderColor)),
      child: Row(children: [
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text("Today's focus", style: AppTextStyles.appSubTitle.copyWith(fontSize: 19)),
          const SizedBox(height: 9),
          Text("$completedTasks of $totalTasks tasks completed", style: AppTextStyles.appSmallDescription.copyWith(color: AppColor.kWhiteColor)),
          const SizedBox(height: 14),
          ClipRRect(borderRadius: BorderRadius.circular(20), child: LinearProgressIndicator(value: progress, minHeight: 7, backgroundColor: Colors.white.withOpacity(.10), valueColor: const AlwaysStoppedAnimation(AppColor.kMintColor))),
        ])),
        const SizedBox(width: 18),
        Container(width: 66, height: 66, decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: AppColor.kMintColor.withOpacity(.6), width: 3), color: AppColor.kMintColor.withOpacity(.10)), child: Center(child: Text("${(progress * 100).round()}%", style: AppTextStyles.appSubTitle.copyWith(fontSize: 17, color: AppColor.kMintColor)))),
      ]),
    );
  }
}
