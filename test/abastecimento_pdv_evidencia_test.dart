import 'package:flutter_test/flutter_test.dart';
import 'package:estrada_que_cuida/features/abastecimento_pdv/providers/abastecimento_pdv_provider.dart';

// Etapa 3 — auditoria de hodômetro por foto: o servidor passou a devolver o
// id do motorista, que vira a pasta da foto no bucket.
void main() {
  test('lê motoristaId da resposta de iniciar_abastecimento_pdv', () {
    final r = ResultadoIniciarPdv.fromJson({
      'status': 'aguardando_pdv',
      'id': 36,
      'motoristaId': '287590b6-a46f-481e-a758-05ac6b5c28c8',
    });
    expect(r.id, 36);
    expect(r.motoristaId, '287590b6-a46f-481e-a758-05ac6b5c28c8');
  });

  test('resposta antiga sem motoristaId continua funcionando', () {
    final r = ResultadoIniciarPdv.fromJson({'status': 'hodometro_invalido'});
    expect(r.motoristaId, isNull);
  });
}
