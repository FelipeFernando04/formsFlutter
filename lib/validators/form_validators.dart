class FormValidators {
  static String? validarVazio(String? value, String nomeCampo) {
    if (value == null || value.trim().isEmpty) {
      return 'O campo $nomeCampo é obrigatório';
    }
    return null;
  }

  static String? validarNome(String? value) {
    final vazio = validarVazio(value, 'Nome');
    if (vazio != null) return vazio;
    if (value!.trim().length < 3) {
      return 'O nome deve ter no mínimo 3 caracteres';
    }
    return null;
  }

  static String? validarEmail(String? value) {
    final vazio = validarVazio(value, 'Email');
    if (vazio != null) return vazio;
    if (!value!.contains('@') || !value.contains('.')) {
      return 'Digite um email válido (ex: email@dominio.com)';
    }
    return null;
  }

  static String? validarCPF(String? value) {
    final vazio = validarVazio(value, 'CPF');
    if (vazio != null) return vazio;
    // Verifica se tem 14 caracteres devido à máscara
    if (value!.length != 14) {
      return 'O CPF deve conter 11 dígitos';
    }
    return null;
  }

  static String? validarTelefone(String? value) {
    final vazio = validarVazio(value, 'Telefone');
    if (vazio != null) return vazio;
    if (value!.length != 15) {
      return 'Telefone inválido. Siga o formato (XX) XXXXX-XXXX';
    }
    return null;
  }

  static String? validarData(String? value) {
    final vazio = validarVazio(value, 'Data de Nascimento');
    if (vazio != null) return vazio;
    if (value!.length != 10) {
      return 'Data inválida. Use DD/MM/AAAA';
    }
    return null;
  }

  static String? validarSenha(String? value) {
    final vazio = validarVazio(value, 'Senha');
    if (vazio != null) return vazio;
    if (value!.length < 6) {
      return 'A senha deve ter no mínimo 6 caracteres';
    }
    return null;
  }

  static String? validarConfirmarSenha(String? value, String senhaDigitada) {
    final vazio = validarVazio(value, 'Confirmar Senha');
    if (vazio != null) return vazio;
    if (value != senhaDigitada) {
      return 'As senhas não coincidem';
    }
    return null;
  }
}