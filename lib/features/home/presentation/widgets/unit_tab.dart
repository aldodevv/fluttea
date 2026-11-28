import 'package:fluttea/core/constants/ui/spacing.dart';
import 'package:fluttea/core/extensions/context_x.dart';
import 'package:fluttea/core/widgets/chips/app_chip.dart';
import 'package:fluttea/core/widgets/feedback/app_snackbar.dart';
import 'package:fluttea/core/widgets/inputs/app_text_field.dart';
import 'package:fluttea/core/widgets/states/empty_view.dart';
import 'package:material_ui/material_ui.dart';

class UnitTab extends StatefulWidget {
  const new({super.key});

  @override
  State<UnitTab> createState() => _UnitTabState();
}

class _UnitTabState extends State<UnitTab> {
  String _query = '';
  AppChipTone? _selectedTone;

  static const List<({String name, String score, String status, AppChipTone tone})> _units = [
    (name: 'Kanwil Jawa Barat', score: '119,22', status: 'Tercapai', tone: AppChipTone.green),
    (name: 'KPPN Bandung I', score: '114,80', status: 'Aktif', tone: AppChipTone.blue),
    (name: 'KPPN Bekasi', score: '102,45', status: 'Perlu Review', tone: AppChipTone.yellow),
    (name: 'KPPN Cirebon', score: '88,10', status: 'Butuh Tindakan', tone: AppChipTone.red),
    (name: 'KPPN Tasikmalaya', score: '—', status: 'Belum Lapor', tone: AppChipTone.gray),
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = _units.where((unit) {
      final matchesQuery = _query.isEmpty || unit.name.toLowerCase().contains(_query.toLowerCase());
      final matchesTone = _selectedTone == null || unit.tone == _selectedTone;
      return matchesQuery && matchesTone;
    }).toList();

    return ListView(
      padding: const EdgeInsets.all(Spacing.md),
      children: [
        AppTextField(
          type: AppInputType.search,
          hint: 'Cari nama unit kerja...',
          onChanged: (value) => setState(() => _query = value),
        ),
        const SizedBox(height: Spacing.sm),
        Wrap(
          spacing: Spacing.xs,
          runSpacing: Spacing.xs,
          children: [
            AppChip(
              text: 'Semua',
              selected: _selectedTone == null,
              onTap: () => setState(() => _selectedTone = null),
            ),
            AppChip(
              text: 'Tercapai',
              tone: AppChipTone.green,
              selected: _selectedTone == AppChipTone.green,
              onTap: () => setState(() => _selectedTone = AppChipTone.green),
            ),
            AppChip(
              text: 'Aktif',
              tone: AppChipTone.blue,
              selected: _selectedTone == AppChipTone.blue,
              onTap: () => setState(() => _selectedTone = AppChipTone.blue),
            ),
            AppChip(
              text: 'Review',
              tone: AppChipTone.yellow,
              selected: _selectedTone == AppChipTone.yellow,
              onTap: () => setState(() => _selectedTone = AppChipTone.yellow),
            ),
            AppChip(
              text: 'Tindakan',
              tone: AppChipTone.red,
              selected: _selectedTone == AppChipTone.red,
              onTap: () => setState(() => _selectedTone = AppChipTone.red),
            ),
          ],
        ),
        const SizedBox(height: Spacing.md),
        if (filtered.isEmpty)
          const EmptyView(
            title: 'Unit Tidak Ditemukan',
            message: 'Coba ubah kata kunci pencarian atau filter status.',
          )
        else
          ...filtered.map(
            (unit) => Padding(
              padding: const EdgeInsets.only(bottom: Spacing.sm),
              child: Card(
                child: ListTile(
                  title: Text(unit.name, style: context.text.titleSmall),
                  subtitle: Text('NKO: ${unit.score}', style: context.text.bodySmall),
                  trailing: AppChip(text: unit.status, tone: unit.tone, size: AppChipSize.small),
                  onTap: () => AppSnackbar.show(
                    context,
                    '${unit.name} — NKO ${unit.score}',
                    title: 'Ringkasan Unit',
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
