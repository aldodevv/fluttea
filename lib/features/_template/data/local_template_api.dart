import 'package:fluttea/core/errors/result.dart';
import 'package:fluttea/features/_template/data/dto/template_dto.dart';
import 'package:fluttea/features/_template/data/template_api.dart';

/// Implementasi lokal sementara [TemplateApi] tanpa panggilan jaringan.
final class LocalTemplateApi implements TemplateApi {
  const new();

  @override
  Future<Result<TemplateDto>> fetchTemplate(String id) async {
    return Result.ok(
      TemplateDto(
        id: id,
        title: 'Template $id',
        description: 'Data lokal sementara tanpa koneksi API.',
      ),
    );
  }
}
