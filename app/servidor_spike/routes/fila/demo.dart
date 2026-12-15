import 'package:dart_frog/dart_frog.dart';
import 'package:fila_core/fila_core.dart';

/// GET /fila/demo — prova que o `fila_core` (dependência por caminho) entra
/// no container e roda no servidor. Usa só pacientes fictícios, montados na
/// hora; não lê nem grava nada.
Response onRequest(RequestContext context) {
  final base = DateTime.utc(2026);
  final fila = Fila(const RegraPrioridadeLegal())
    ..entrar(Paciente(id: 'A001', nome: 'Ana Fictícia', chegada: base))
    ..entrar(
      Paciente(
        id: 'A002',
        nome: 'Bruno Fictício',
        chegada: base.add(const Duration(minutes: 1)),
        prioridade: TipoPrioridade.legal,
      ),
    )
    ..entrar(
      Paciente(
        id: 'A003',
        nome: 'Carla Fictícia',
        chegada: base.add(const Duration(minutes: 2)),
        prioridade: TipoPrioridade.legal80,
      ),
    );

  return Response.json(
    body: {
      'regra': 'RegraPrioridadeLegal (hipótese)',
      'ordem': [
        for (final p in fila.pacientesEmOrdem)
          {
            'id': p.id,
            'posicao': fila.posicaoDe(p.id),
            'prioridade': p.prioridade.name,
          },
      ],
    },
  );
}
