import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:notes_sphere/utils/app_text_styles.dart';
import 'package:notes_sphere/utils/colors.dart';

class HomeTodoWidget extends StatelessWidget {
  final String title, date, time;
  final bool isComplete;
  const HomeTodoWidget({super.key, required this.title, required this.date, required this.time, required this.isComplete});

  @override
  Widget build(BuildContext context) {
    final dt = DateTime.tryParse(date) ?? DateTime.now();
    final tm = DateTime.tryParse(time) ?? DateTime.now();
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
      width: double.infinity,
      decoration: BoxDecoration(color: AppColor.kCardColor, borderRadius: BorderRadius.circular(19), border: Border.all(color: AppColor.kBorderColor)),
      child: Row(children: [
        Container(width: 42, height: 42, decoration: BoxDecoration(color: (isComplete ? AppColor.kMintColor : AppColor.kFaBuColor).withOpacity(.13), borderRadius: BorderRadius.circular(14)), child: Icon(isComplete ? Icons.check_rounded : Icons.schedule_rounded, color: isComplete ? AppColor.kMintColor : AppColor.kFaBuColor)),
        const SizedBox(width: 13),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, maxLines: 1, overflow: TextOverflow.ellipsis, style: AppTextStyles.appLaegeDescription.copyWith(fontSize: 15, fontWeight: FontWeight.w700)),
          const SizedBox(height: 5),
          Text("${DateFormat("MMM d").format(dt)}  ·  ${DateFormat.Hm().format(tm)}", style: AppTextStyles.appSmallDescription),
        ])),
        if (isComplete) const Icon(Icons.verified_rounded, color: AppColor.kMintColor, size: 19),
      ]),
    );
  }
}
