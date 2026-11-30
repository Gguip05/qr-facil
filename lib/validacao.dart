/// Regras de validação do conteúdo digitado antes de gerar o QR Code.
library;

/// Mensagem exibida quando o texto parece um link, mas não tem endereço.
const mensagemLinkInvalido = 'Link inválido: informe um endereço após http(s)://';

/// Valida o conteúdo que será codificado no QR Code.
///
/// Regra (Issue #3): um texto que começa com `http://` ou `https://` só é
/// aceito se tiver um domínio válido depois do protocolo. Isso evita gerar
/// um QR Code que leva o usuário a um link quebrado.
///
/// Retorna `null` quando o conteúdo é válido (ou vazio) e a mensagem de erro
/// quando deve ser recusado.
String? validarConteudo(String texto) {
  final conteudo = texto.trim();
  final pareceLink = RegExp(r'^https?://', caseSensitive: false);
  if (!pareceLink.hasMatch(conteudo)) {
    return null;
  }

  final uri = Uri.tryParse(conteudo);
  final host = uri?.host ?? '';
  final hostValido = RegExp(r'^[a-z0-9-]+(\.[a-z0-9-]+)+$', caseSensitive: false)
      .hasMatch(host);
  return hostValido ? null : mensagemLinkInvalido;
}
