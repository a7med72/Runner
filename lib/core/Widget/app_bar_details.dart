import 'package:flutter/material.dart';

import '../../../../core/Thems/Theme/theme_extensions.dart';
import '../../../../core/Thems/Typography/styles.dart';

class AppBarDetails extends StatefulWidget implements PreferredSizeWidget {
  final String tittle;
  const AppBarDetails({super.key, required this.tittle});

  @override
  State<AppBarDetails> createState() => _AppBarDetailsState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _AppBarDetailsState extends State<AppBarDetails> {
  @override
  Widget build(BuildContext context) {
    return AppBar(
      leadingWidth: 240,
      leading: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: Icon(Icons.arrow_back_ios, color: context.extraColors.text),
          ),
          Expanded(
            child: Text(
              widget.tittle,
              style: TextStyles.headingBoldMedium.copyWith(
                color: context.colors.primary,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),

      // shadowColor: context.colors.onSecondary,
    );
  }
}
