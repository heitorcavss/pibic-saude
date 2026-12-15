import 'dart:io';

import 'package:dart_frog/dart_frog.dart';
import 'package:jose/jose.dart';

/// GET /eu — testa a validação do login do Supabase no próprio servidor.
///
/// O app mandaria `Authorization: Bearer <token>`, o token que o Supabase deu
/// ao usuário. O servidor confere a assinatura pela chave pública do projeto
/// (endereço JWKS), sem perguntar ao Supabase a cada pedido. Só funciona se o
/// projeto usar chaves assimétricas (ES256 ou RS256), como recomenda o ADR.
///
/// A URL do projeto vem da variável de ambiente SUPABASE_URL (nunca no código).
Future<Response> onRequest(RequestContext context) async {
  final supabaseUrl = Platform.environment['SUPABASE_URL'];
  if (supabaseUrl == null || supabaseUrl.isEmpty) {
    return Response.json(
      statusCode: HttpStatus.serviceUnavailable,
      body: {'erro': 'SUPABASE_URL não configurada'},
    );
  }

  final cabecalho = context.request.headers[HttpHeaders.authorizationHeader];
  if (cabecalho == null || !cabecalho.startsWith('Bearer ')) {
    return Response.json(
      statusCode: HttpStatus.unauthorized,
      body: {'erro': 'falta o token (Authorization: Bearer ...)'},
    );
  }
  final token = cabecalho.substring('Bearer '.length);

  final inicio = Stopwatch()..start();
  try {
    final jwt = await JsonWebToken.decodeAndVerify(
      token,
      _chaves(supabaseUrl),
      allowedArguments: const ['ES256', 'RS256'],
    );
    final problemas = jwt.claims
        .validate(issuer: Uri.parse('$supabaseUrl/auth/v1'))
        .map((e) => e.toString())
        .toList();
    if (problemas.isNotEmpty) {
      return Response.json(
        statusCode: HttpStatus.unauthorized,
        body: {'erro': 'token inválido', 'detalhes': problemas},
      );
    }
    return Response.json(
      body: {
        'ok': true,
        'usuario': jwt.claims.subject,
        'expiraEm': jwt.claims.expiry?.toIso8601String(),
        'validacaoMs': inicio.elapsedMilliseconds,
      },
    );
  } on Exception catch (e) {
    return Response.json(
      statusCode: HttpStatus.unauthorized,
      body: {'erro': 'assinatura não conferiu', 'detalhes': e.toString()},
    );
  }
}

/// Guarda as chaves públicas entre pedidos: só a primeira validação depois
/// de o servidor subir busca o JWKS na internet.
JsonWebKeyStore? _cache;

JsonWebKeyStore _chaves(String supabaseUrl) => _cache ??= JsonWebKeyStore()
  ..addKeySetUrl(Uri.parse('$supabaseUrl/auth/v1/.well-known/jwks.json'));
