import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/utils/app_styles.dart';
import 'package:material_ui/material_ui.dart';

class SwitchOption {
  final String? text;
  final IconData? icon;

  const SwitchOption({this.text, this.icon});
}

class TwoOptionSwitch extends StatelessWidget {
  final SwitchOption firstOption;
  final SwitchOption secondOption;
  final bool isFirstSelected;
  final VoidCallback onFirstTap;
  final VoidCallback onSecondTap;

  const TwoOptionSwitch({
    super.key,
    required this.firstOption,
    required this.secondOption,
    required this.isFirstSelected,
    required this.onFirstTap,
    required this.onSecondTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Theme.of(context).primaryColor, width: 2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildOption(context, firstOption, isFirstSelected, onFirstTap),
          _buildOption(context, secondOption, !isFirstSelected, onSecondTap),
        ],
      ),
    );
  }

  Widget _buildOption(
    BuildContext context,
    SwitchOption option,
    bool isSelected,
    VoidCallback onTap,
  ) {
    final primaryColor = Theme.of(context).primaryColor;
    final contentColor = isSelected ? AppColors.whiteColor : primaryColor;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? primaryColor : AppColors.transparentColor,
          borderRadius: BorderRadius.circular(30),
        ),
        child: option.icon != null
            ? Icon(option.icon, size: 20, color: contentColor)
            : Text(
                option.text ?? '',
                style: AppStyles.medium14White.copyWith(color: contentColor),
              ),
      ),
    );
  }
}