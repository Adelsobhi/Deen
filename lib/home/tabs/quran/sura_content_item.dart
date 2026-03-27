import 'package:flutter/material.dart';
import 'package:my_islamy/utils/app_colors.dart';
import 'package:my_islamy/utils/app_styles.dart';

class SuraContentItem extends StatefulWidget {
  final String content;
  final int index;

  const SuraContentItem(
      {super.key, required this.content, required this.index});

  @override
  State<SuraContentItem> createState() => _SuraContentItemState();
}

class _SuraContentItemState extends State<SuraContentItem> {
  bool isSelected = false;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        setState(() {
          isSelected = !isSelected;
        });
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryDark : Colors.transparent,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: AppColors.primaryDark, width: 1),
        ),
        child: Center(
          child: Text(
            "${widget.content}[${widget.index + 1}]",
            textAlign: TextAlign.center,
            textDirection: TextDirection.rtl,
            style: isSelected ? AppStyles.bold20White : AppStyles.bold20Primary
            ,

          ),
        ),
      ),
    );
  }
}
