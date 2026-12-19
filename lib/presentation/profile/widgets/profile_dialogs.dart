import 'package:booktable/presentation/resources/color_manager.dart';
import 'package:booktable/presentation/resources/strings_manager.dart';
import 'package:booktable/presentation/resources/style_manager.dart';
import 'package:flutter/material.dart';

Future<String?> showEditProfileFieldDialog({
  required BuildContext context,
  required String title,
  required String initialValue,
  required TextInputType keyboardType,
  String? hintText,
  String? Function(String)? validator,
}) {
  return showDialog<String>(
    context: context,
    builder: (dialogContext) {
      return _EditProfileFieldDialog(
        title: title,
        initialValue: initialValue,
        keyboardType: keyboardType,
        hintText: hintText,
        validator: validator,
      );
    },
  );
}

class _EditProfileFieldDialog extends StatefulWidget {
  const _EditProfileFieldDialog({
    required this.title,
    required this.initialValue,
    required this.keyboardType,
    this.hintText,
    this.validator,
  });

  final String title;
  final String initialValue;
  final TextInputType keyboardType;
  final String? hintText;
  final String? Function(String)? validator;

  @override
  State<_EditProfileFieldDialog> createState() =>
      _EditProfileFieldDialogState();
}

class _EditProfileFieldDialogState extends State<_EditProfileFieldDialog> {
  late final TextEditingController _controller;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? true) {
      Navigator.pop(context, _controller.text.trim());
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: ColorManager.secondary,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: ColorManager.primary.withValues(alpha: 0.4)),
      ),
      title: Text(
        widget.title,
        style: StyleManager.getBoldStyle(
          color: ColorManager.primary,
          fontSize: 16,
        ),
      ),
      content: Form(
        key: _formKey,
        child: TextFormField(
          controller: _controller,
          autofocus: true,
          keyboardType: widget.keyboardType,
          onFieldSubmitted: (_) => _submit(),
          style: StyleManager.getRegularStyle(
            color: ColorManager.white,
            fontSize: 14,
          ),
          cursorColor: ColorManager.primary,
          validator: (value) => widget.validator?.call(value ?? ''),
          decoration: InputDecoration(
            hintText: widget.hintText,
            hintStyle: StyleManager.getRegularStyle(
              color: ColorManager.sub.withValues(alpha: 0.5),
              fontSize: 13,
            ),
            errorStyle: StyleManager.getRegularStyle(
              color: Colors.redAccent,
              fontSize: 12,
            ),
            enabledBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: ColorManager.tertiary),
            ),
            focusedBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: ColorManager.primary),
            ),
            errorBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.redAccent),
            ),
            focusedErrorBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.redAccent),
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(
            AppStrings.cancel,
            style: StyleManager.getMediumStyle(
              color: ColorManager.sub,
              fontSize: 13,
            ),
          ),
        ),
        TextButton(
          onPressed: _submit,
          child: Text(
            AppStrings.save,
            style: StyleManager.getBoldStyle(
              color: ColorManager.primary,
              fontSize: 13,
            ),
          ),
        ),
      ],
    );
  }
}

Future<void> showProfileSavingsInfoDialog(BuildContext context) {
  return showDialog<void>(
    context: context,
    builder: (dialogContext) {
      return AlertDialog(
        backgroundColor: ColorManager.secondary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(color: ColorManager.primary.withValues(alpha: 0.4)),
        ),
        title: Text(
          '${AppStrings.your}${AppStrings.savings}',
          style: StyleManager.getBoldStyle(
            color: ColorManager.primary,
            fontSize: 16,
          ),
        ),
        content: Text(
          AppStrings.savingsInfoMessage,
          style: StyleManager.getRegularStyle(
            color: ColorManager.sub,
            fontSize: 14,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(
              AppStrings.ok,
              style: StyleManager.getBoldStyle(
                color: ColorManager.primary,
                fontSize: 13,
              ),
            ),
          ),
        ],
      );
    },
  );
}

Future<bool> showLogoutConfirmationDialog(BuildContext context) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) {
      return AlertDialog(
        backgroundColor: ColorManager.secondary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(color: ColorManager.primary.withValues(alpha: 0.4)),
        ),
        title: Text(
          AppStrings.logOut,
          style: StyleManager.getBoldStyle(
            color: ColorManager.primary,
            fontSize: 16,
          ),
        ),
        content: Text(
          AppStrings.logoutConfirmMessage,
          style: StyleManager.getRegularStyle(
            color: ColorManager.sub,
            fontSize: 14,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(
              AppStrings.cancel,
              style: StyleManager.getMediumStyle(
                color: ColorManager.sub,
                fontSize: 13,
              ),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(
              AppStrings.logOut,
              style: StyleManager.getBoldStyle(
                color: ColorManager.primary,
                fontSize: 13,
              ),
            ),
          ),
        ],
      );
    },
  );

  return confirmed ?? false;
}
