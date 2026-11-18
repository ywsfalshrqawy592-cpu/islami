import 'package:flutter/material.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_fonts.dart';
import '../../../utils/assets_manager.dart';

class SurasSearchBar extends StatefulWidget {
  final Function(String) onSearch;

  const SurasSearchBar({
    super.key,
    required this.onSearch,
  });

  @override
  State<SurasSearchBar> createState() => _SurasSearchBarState();
}

class _SurasSearchBarState extends State<SurasSearchBar> {
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: 0.021 * height,
        horizontal: 0.046 * width,
      ),
      child: TextField(
        cursorColor: AppColors.gold,
        style: AppFonts.bold20White(),
        decoration: InputDecoration(
          hintText: "Sura Name",
          hintStyle: AppFonts.bold16White(),
          prefixIcon: Image.asset(AssetsManager.fieldIcon),
          enabledBorder: buildTextFieldDecoration(),
          focusedBorder: buildTextFieldDecoration(),
        ),
        onChanged: widget.onSearch,
      ),
    );
  }

  OutlineInputBorder buildTextFieldDecoration() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(
        color: AppColors.gold,
        width: 2,
      ),
    );
  }
}
