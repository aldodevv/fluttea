import 'package:fluttea/core/constants/ui/spacing.dart';
import 'package:fluttea/core/widgets/chips/app_chip.dart';
import 'package:fluttea/core/widgets/feedback/app_snackbar.dart';
import 'package:fluttea/core/widgets/layout/section.dart';
import 'package:fluttea/core/widgets/stepper/app_stepper.dart';
import 'package:material_ui/material_ui.dart';

class AgendaTab extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(Spacing.md),
      children: [
        Section(
          title: 'Alur Persetujuan Agenda',
          subtitle: 'Contoh status step yang dapat dikustomisasi per langkah',
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(Spacing.md),
              child: AppStepper(
                onStepTapped: (index) =>
                    AppSnackbar.show(context, 'Membuka detail tahapan #${index + 1}'),
                steps: const [
                  AppStepItem(
                    title: 'Pengajuan Jadwal Rapat',
                    subtitle: '09:00 WIB • Selesai diverifikasi',
                    status: AppStepStatus.success,
                    trailing: AppChip(
                      text: 'Selesai',
                      tone: AppChipTone.green,
                      size: AppChipSize.small,
                    ),
                  ),
                  AppStepItem(
                    title: 'Sinkronisasi Dokumen IKU',
                    subtitle: '10:30 WIB • Lampiran gagal diunggah',
                    status: AppStepStatus.failed,
                    icon: Icons.error_outline_rounded,
                    trailing: AppChip(
                      text: 'Gagal',
                      tone: AppChipTone.red,
                      size: AppChipSize.small,
                    ),
                  ),
                  AppStepItem(
                    title: 'Rapat Evaluasi Triwulan',
                    subtitle: '13:30 WIB • Sedang berlangsung',
                    status: AppStepStatus.active,
                    icon: Icons.groups_rounded,
                    trailing: AppChip(
                      text: 'Berjalan',
                      tone: AppChipTone.blue,
                      size: AppChipSize.small,
                    ),
                  ),
                  AppStepItem(
                    title: 'Notulensi & Tindak Lanjut',
                    subtitle: '16:00 WIB • Menunggu sesi selesai',
                    status: AppStepStatus.pending,
                    trailing: AppChip(text: 'Menunggu', size: AppChipSize.small),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
