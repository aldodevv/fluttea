import 'package:fluttea/core/constants/ui/spacing.dart';
import 'package:fluttea/core/extensions/context_x.dart';
import 'package:fluttea/core/widgets/buttons/app_icon_pill_group.dart';
import 'package:material_ui/material_ui.dart';

export 'package:fluttea/core/widgets/buttons/app_icon_pill_action.dart';

/// Top bar minimalis EIS (DESIGN.md §3.A): kiri = avatar/back + eyebrow + judul, kanan = kapsul aksi.
class AppTopBar extends StatelessWidget implements PreferredSizeWidget {
  const new({super.key, required this.title, this.eyebrow, this.leading, this.actions = const []});

  final String title;

  /// Label kecil oranye di atas judul (nama instansi / kategori layar).
  final String? eyebrow;
  final Widget? leading;
  final List<AppIconPillAction> actions;

  static const double _height = 68;

  @override
  Size get preferredSize => const Size.fromHeight(_height);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.colors.surface,
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: _height,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: Spacing.md),
            child: Row(
              spacing: Spacing.sm + Spacing.xs / 2,
              children: [
                ?leading,
                Expanded(
                  child: Semantics(
                    header: true,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (eyebrow != null)
                          Text(
                            eyebrow!.toUpperCase(),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: context.text.labelSmall?.copyWith(color: context.colors.primary),
                          ),
                        Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.text.titleSmall,
                        ),
                      ],
                    ),
                  ),
                ),
                if (actions.isNotEmpty) AppIconPillGroup(actions: actions),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
