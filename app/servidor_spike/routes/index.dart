import 'package:dart_frog/dart_frog.dart';

/// GET / — saúde do servidor. Serve para acordar o Render e medir o tempo
/// de resposta.
Response onRequest(RequestContext context) {
  return Response.json(
    body: {
      'ok': true,
      'servico': 'servidor_spike',
      'agora': DateTime.now().toUtc().toIso8601String(),
      'iniciadoEm': iniciadoEm.toIso8601String(),
    },
  );
}

/// Momento do primeiro pedido atendido por este processo (variável global em
/// Dart só é criada no primeiro uso). Muda quando o Render acorda ou reinicia.
final DateTime iniciadoEm = DateTime.now().toUtc();
