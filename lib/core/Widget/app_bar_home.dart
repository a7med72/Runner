import 'package:flutter/material.dart';
import 'package:runnerapp/core/Routing/extension_router.dart';

import '../../../../core/Thems/Theme/theme_extensions.dart';
import '../../../../core/Thems/Typography/styles.dart';
import '../Routing/routres.dart';

class AppBarHome extends StatefulWidget implements PreferredSizeWidget {
  final String tittle;
  const AppBarHome({super.key, required this.tittle});

  @override
  State<AppBarHome> createState() => _AppBarHomeState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _AppBarHomeState extends State<AppBarHome> {
  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        // context.tr("home"),
        widget.tittle,
        style: TextStyles.headingBoldLarg.copyWith(
          color: context.colors.primary,
        ),
      ),
      actions: [
        IconButton(
          onPressed: () {
            context.pushNamed(Routre.notification);
          },
          icon: Icon(Icons.notifications, color: context.extraColors.text),
        ),
      ],
      // shadowColor: context.colors.onSecondary,
    );
  }
}
