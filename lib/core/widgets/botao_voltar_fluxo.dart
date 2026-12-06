import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// 06/12/2026 (pedido do Daniel): no fluxo Abastecer, "Voltar" em todas as
// telas antes da conclusão, para o motorista corrigir o que errou. Essas
// telas têm menu lateral, e o Flutter troca a seta de voltar pelo ícone do
// menu quando há menu — por isso o Voltar vai à esquerda, escrito por
// extenso, e o menu passa para a direita (BotaoMenuLateral).

/// Volta uma tela; se não houver tela anterior (abriu direto pelo link), vai ao início.
void voltarNoFluxo(BuildContext context) {
  if (context.canPop()) {
    context.pop();
  } else {
    context.go('/');
  }
}

class BotaoVoltarFluxo extends StatelessWidget {
  /// Ação própria da tela (ex.: perguntar antes de cancelar o código). Sem ela, só volta.
  final VoidCallback? onVoltar;

  const BotaoVoltarFluxo({super.key, this.onVoltar});

  /// Largura para o AppBar caber "Voltar" escrito.
  static const double largura = 104;

  @override
  Widget build(BuildContext context) {
    final cor = IconTheme.of(context).color;
    return TextButton.icon(
      onPressed: onVoltar ?? () => voltarNoFluxo(context),
      icon: Icon(Icons.arrow_back, color: cor),
      label: Text('Voltar', style: TextStyle(color: cor, fontWeight: FontWeight.w600)),
      style: TextButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 8)),
    );
  }
}

/// Ícone do menu lateral no canto direito (o esquerdo ficou com o Voltar).
class BotaoMenuLateral extends StatelessWidget {
  const BotaoMenuLateral({super.key});

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (ctx) => IconButton(
        icon: const Icon(Icons.menu),
        tooltip: 'Menu',
        onPressed: () => Scaffold.of(ctx).openDrawer(),
      ),
    );
  }
}
