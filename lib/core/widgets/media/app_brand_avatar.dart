import 'package:fluttea/core/constants/app/app_info.dart';
import 'package:fluttea/core/extensions/context_x.dart';
import 'package:fluttea/core/widgets/media/app_avatar.dart';
import 'package:material_ui/material_ui.dart';

/// Avatar inisial instansi berlatar tint oranye + cincin tipis (top bar & login).
class AppBrandAvatar extends StatelessWidget {
  const new({super.key, this.radius = 19});

  final double radius;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: AppInfo.organizationName,
      excludeSemantics: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: context.colors.primary.withValues(alpha: 0.28)),
        ),
        child: AppAvatar(
          name: AppInfo.organizationName,
          initials: AppInfo.organizationInitials,
          radius: radius,
        ),
      ),
    );
  }
}
