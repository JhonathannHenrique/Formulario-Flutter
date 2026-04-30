class FormValidators {
  static String? validarNome(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'O nome completo é obrigatório';
    }
    if (value.trim().split(' ').length < 2) {
      return 'Digite seu nome e sobrenome';
    }
    if (value.trim().length < 3) {
      return 'O nome deve ter pelo menos 3 caracteres';
    }
    return null;
  }

  static String? validarEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'O e-mail é obrigatório';
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return 'Digite um e-mail válido (ex: usuario@email.com)';
    }
    return null;
  }

  static String? validarCPF(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'O CPF é obrigatório';
    }
    final digitsOnly = value.replaceAll(RegExp(r'\D'), '');
    if (digitsOnly.length != 11) {
      return 'O CPF deve conter 11 dígitos';
    }
    return null;
  }

  static String? validarTelefone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'O telefone é obrigatório';
    }
    final digitsOnly = value.replaceAll(RegExp(r'\D'), '');
    if (digitsOnly.length < 10 || digitsOnly.length > 11) {
      return 'Digite um telefone válido com DDD';
    }
    return null;
  }

  static String? validarDataNascimento(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'A data de nascimento é obrigatória';
    }
    
    final dateRegex = RegExp(r'^\d{2}/\d{2}/\d{4}$');
    if (!dateRegex.hasMatch(value)) {
      return 'Use o formato DD/MM/AAAA';
    }

    final partes = value.split('/');
    final dia = int.parse(partes[0]);
    final mes = int.parse(partes[1]);
    final ano = int.parse(partes[2]);

    if (mes < 1 || mes > 12) return 'Mês inválido';
    if (dia < 1 || dia > 31) return 'Dia inválido';
    if (ano < 1900 || ano > DateTime.now().year) return 'Ano inválido';

    return null;
  }

  static String? validarSenha(String? value) {
    if (value == null || value.isEmpty) {
      return 'A senha é obrigatória';
    }
    if (value.length < 6) {
      return 'A senha deve ter pelo menos 6 caracteres';
    }
    return null;
  }

  static String? validarConfirmarSenha(String? value, String senha) {
    if (value == null || value.isEmpty) {
      return 'Confirme sua senha';
    }
    if (value != senha) {
      return 'As senhas não coincidem';
    }
    return null;
  }
}
