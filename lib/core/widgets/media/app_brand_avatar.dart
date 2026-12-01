import 'package:fluttea/core/constants/app/app_info.dart';
import 'package:fluttea/core/extensions/context_x.dart';
import 'package:fluttea/core/widgets/media/app_avatar.dart';
import 'package:material_ui/material_ui.dart';

/// Avatar inisial instansi berlatar tint oranye + cincin tipis (top bar & login).
/// Default memakai identitas di [AppInfo].
class AppBrandAvatar extends StatelessWidget {
  const new({super.key, this.radius = 19, this.name, this.initials});

  final double radius;
  final String? name;
  final String? initials;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: name ?? AppInfo.organizationName,
      excludeSemantics: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: context.colors.primary.withValues(alpha: 0.28)),
        ),
        child: AppAvatar(
          name: name ?? AppInfo.organizationName,
          initials: initials ?? AppInfo.organizationInitials,
          radius: radius,
        ),
      ),
    );
  }
}
