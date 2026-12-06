import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:estrada_que_cuida/core/widgets/botao_voltar_fluxo.dart';

// 06/12/2026 — "Voltar" no fluxo Abastecer.
void main() {
  GoRouter roteador(String inicial) => GoRouter(
        initialLocation: inicial,
        routes: [
          GoRoute(path: '/', builder: (_, __) => const Scaffold(body: Text('INICIO'))),
          GoRoute(
            path: '/etapa',
            builder: (_, __) => Scaffold(
              appBar: AppBar(leading: const BotaoVoltarFluxo(), leadingWidth: BotaoVoltarFluxo.largura),
              body: const Text('ETAPA'),
            ),
          ),
        ],
      );

  testWidgets('mostra "Voltar" escrito e volta para a tela anterior', (tester) async {
    final r = roteador('/');
    await tester.pumpWidget(MaterialApp.router(routerConfig: r));
    r.push('/etapa');
    await tester.pumpAndSettle();
    expect(find.text('Voltar'), findsOneWidget);
    await tester.tap(find.text('Voltar'));
    await tester.pumpAndSettle();
    expect(find.text('INICIO'), findsOneWidget);
  });

  testWidgets('sem tela anterior, vai para o início', (tester) async {
    final r = roteador('/etapa');
    await tester.pumpWidget(MaterialApp.router(routerConfig: r));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Voltar'));
    await tester.pumpAndSettle();
    expect(find.text('INICIO'), findsOneWidget);
  });
}
