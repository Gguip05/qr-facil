import 'package:flutter_test/flutter_test.dart';
import 'package:gerador_qr/validacao.dart';

void main() {
  group('validarConteudo (Issue #3)', () {
    test('aceita texto comum', () {
      expect(validarConteudo('Olá, mundo'), isNull);
    });

    test('aceita link com domínio', () {
      expect(validarConteudo('https://flutter.dev'), isNull);
      expect(validarConteudo('http://exemplo.com.br/pagina?id=1'), isNull);
    });

    test('recusa link sem endereço após o protocolo', () {
      expect(validarConteudo('https://'), mensagemLinkInvalido);
      expect(validarConteudo('http://   '), mensagemLinkInvalido);
    });

    test('recusa link com domínio sem ponto', () {
      expect(validarConteudo('https://flutter'), mensagemLinkInvalido);
    });
  });
}
