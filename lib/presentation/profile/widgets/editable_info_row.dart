import 'package:booktable/presentation/resources/color_manager.dart';
import 'package:booktable/presentation/resources/style_manager.dart';
import 'package:flutter/material.dart';

class EditableInfoRow extends StatelessWidget {
  const EditableInfoRow({
    super.key,
    required this.text,
    required this.onEditTap,
  });

  final String text;
  final VoidCallback onEditTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: InkWell(
        onTap: onEditTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: Text(
                  text,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: StyleManager.getBoldStyle(
                    color: ColorManager.white,
                    fontSize: 15,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              const Icon(
                Icons.edit_outlined,
                color: ColorManager.primary,
                size: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
