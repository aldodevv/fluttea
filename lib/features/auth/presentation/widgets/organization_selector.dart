import 'package:fluttea/core/constants/ui/icon_sizes.dart';
import 'package:fluttea/core/constants/ui/radii.dart';
import 'package:fluttea/core/constants/ui/spacing.dart';
import 'package:fluttea/core/extensions/context_x.dart';
import 'package:fluttea/core/widgets/feedback/app_bottom_sheet.dart';
import 'package:fluttea/core/widgets/media/app_brand_avatar.dart';
import 'package:fluttea/features/auth/domain/models/organization.dart';
import 'package:fluttea/features/auth/state/organization_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Logo + nama instansi di atas form login; ketuk untuk memilih instansi lewat bottom sheet.
class OrganizationSelector extends ConsumerWidget {
  const new({super.key});

  static const double _avatarRadius = Spacing.lg + Spacing.xs;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final organizations = ref.watch(organizationsProvider);
    final selected = ref.watch(selectedOrganizationProvider);

    if (organizations.hasError && selected == null) {
      return _Header(
        label: context.l10n.authOrgLoadFailed,
        labelColor: context.colors.error,
        onTap: () => ref.invalidate(organizationsProvider),
      );
    }

    return _Header(
      organization: selected,
      label: selected?.name.toUpperCase(),
      semanticLabel: selected == null ? null : context.l10n.authOrgSelectSemantics(selected.name),
      showChevron: selected != null,
      onTap: selected == null
          ? null
          : () => _openPicker(context, ref, organizations.value ?? const [], selected),
    );
  }

  Future<void> _openPicker(
    BuildContext context,
    WidgetRef ref,
    List<Organization> organizations,
    Organization selected,
  ) async {
    final picked = await AppBottomSheet.show<Organization>(
      context,
      title: context.l10n.authOrgSelectTitle,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final organization in organizations)
            _OrganizationTile(organization: organization, isSelected: organization == selected),
        ],
      ),
    );
    if (picked != null) {
      ref.read(selectedOrganizationIdProvider.notifier).selectedId = picked.id;
    }
  }
}

class _Header extends StatelessWidget {
  const new({
    this.organization,
    this.label,
    this.labelColor,
    this.semanticLabel,
    this.showChevron = false,
    this.onTap,
  });

  final Organization? organization;
  final String? label;
  final Color? labelColor;
  final String? semanticLabel;
  final bool showChevron;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final color = labelColor ?? context.colors.primary;

    return Semantics(
      button: onTap != null,
      label: semanticLabel ?? label,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(Radii.lg),
        child: Padding(
          padding: const EdgeInsets.all(Spacing.sm),
          child: Column(
            children: [
              AppBrandAvatar(
                radius: OrganizationSelector._avatarRadius,
                name: organization?.name,
                initials: organization?.initials,
              ),
              const SizedBox(height: Spacing.sm + Spacing.xs),
              Row(
                mainAxisSize: MainAxisSize.min,
                spacing: Spacing.xs,
                children: [
                  Flexible(
                    child: Text(
                      label ?? '',
                      textAlign: TextAlign.center,
                      style: context.text.labelSmall?.copyWith(color: color),
                    ),
                  ),
                  if (showChevron)
                    Icon(Icons.keyboard_arrow_down_rounded, size: IconSizes.sm + 2, color: color),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OrganizationTile extends StatelessWidget {
  const new({required this.organization, required this.isSelected});

  final Organization organization;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: isSelected,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: Spacing.sm),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Radii.md)),
        selected: isSelected,
        selectedTileColor: context.surfaceColors.accentSoft,
        leading: AppBrandAvatar(name: organization.name, initials: organization.initials),
        title: Text(organization.name, style: context.text.bodyLarge),
        trailing: isSelected
            ? Icon(Icons.check_circle_rounded, color: context.colors.primary)
            : null,
        onTap: () => Navigator.of(context).pop(organization),
      ),
    );
  }
}
