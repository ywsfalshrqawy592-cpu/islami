import 'package:flutter/material.dart';
import 'package:islami/screens/home/widgets/most_recent_widget.dart';
import 'package:islami/utils/app_fonts.dart';

class MostRecentlySection extends StatelessWidget {
  const MostRecentlySection({super.key, required this.suraIndices});

  final List<int> suraIndices;

  @override
  Widget build(BuildContext context) {
    if (suraIndices.isEmpty) return const SizedBox.shrink();

    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(
            left: 0.046 * width,
            bottom: height * 0.01,
          ),
          child: Text('Most Recently', style: AppFonts.bold16White()),
        ),
        MostRecent(suraIndices: suraIndices),
      ],
    );
  }
}
