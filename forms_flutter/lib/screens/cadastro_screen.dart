import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import '../validators/form_validators.dart';

class CadastroScreen extends StatefulWidget {
  const CadastroScreen({super.key});

  @override
  State<CadastroScreen> createState() => _CadastroScreenState();
}

class _CadastroScreenState extends State<CadastroScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nomeController = TextEditingController();
  final _emailController = TextEditingController();
  final _cpfController = TextEditingController();
  final _telefoneController = TextEditingController();
  final _dataNascController = TextEditingController();
  final _senhaController = TextEditingController();
  final _confirmarSenhaController = TextEditingController();

  final _nomeFocus = FocusNode();
  final _emailFocus = FocusNode();
  final _cpfFocus = FocusNode();
  final _telefoneFocus = FocusNode();
  final _dataNascFocus = FocusNode();
  final _senhaFocus = FocusNode();
  final _confirmarSenhaFocus = FocusNode();

  final _cpfMask = MaskTextInputFormatter(
    mask: '###.###.###-##',
    filter: {"#": RegExp(r'[0-9]')},
  );
  final _telMask = MaskTextInputFormatter(
    mask: '(##) #####-####',
    filter: {"#": RegExp(r'[0-9]')},
  );
  final _dataMask = MaskTextInputFormatter(
    mask: '##/##/####',
    filter: {"#": RegExp(r'[0-9]')},
  );

  bool _enviando = false;
  bool _emailVerificando = false;
  String? _emailErroAssincrono;
  bool _termosAceitos = false;
  bool _senhaVisivel = false;

  final List<String> _emailsExistentes = ['admin@teste.com', 'user@teste.com'];

  @override
  void initState() {
    super.initState();
    _emailFocus.addListener(_verificarEmailAssincrono);
  }

  @override
  void dispose() {
    _nomeController.dispose();
    _emailController.dispose();
    _cpfController.dispose();
    _telefoneController.dispose();
    _dataNascController.dispose();
    _senhaController.dispose();
    _confirmarSenhaController.dispose();

    _nomeFocus.dispose();
    _emailFocus.removeListener(_verificarEmailAssincrono);
    _emailFocus.dispose();
    _cpfFocus.dispose();
    _telefoneFocus.dispose();
    _dataNascFocus.dispose();
    _senhaFocus.dispose();
    _confirmarSenhaFocus.dispose();
    super.dispose();
  }

  Future<void> _verificarEmailAssincrono() async {
    if (!_emailFocus.hasFocus && _emailController.text.isNotEmpty) {
      if (FormValidators.validarEmail(_emailController.text) == null) {
        setState(() {
          _emailVerificando = true;
          _emailErroAssincrono = null;
        });

        await Future.delayed(const Duration(seconds: 1));

        if (_emailsExistentes.contains(_emailController.text.toLowerCase())) {
          setState(() {
            _emailErroAssincrono = 'Este e-mail já está em uso';
          });
        }

        setState(() {
          _emailVerificando = false;
        });
      }
    }
  }

  Future<void> _submeterFormulario() async {
    final isValid = _formKey.currentState!.validate();

    if (!isValid || !_termosAceitos || _emailErroAssincrono != null) {
      if (!_termosAceitos) {
        _mostrarSnackBar('Você precisa aceitar os termos de uso', Colors.red);
      } else if (_emailErroAssincrono != null) {
        _mostrarSnackBar('Corrija os erros antes de continuar', Colors.red);
      } else {
        _mostrarSnackBar('Por favor, preencha todos os campos corretamente', Colors.red);
      }
      return;
    }

    setState(() => _enviando = true);

    await Future.delayed(const Duration(seconds: 2));

    setState(() => _enviando = false);

    _mostrarSnackBar('Cadastro realizado com sucesso!', Colors.green);
    _exibirDialogResumo();
  }

  void _mostrarSnackBar(String mensagem, Color cor) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensagem),
        backgroundColor: cor,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _exibirDialogResumo() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.green),
            const SizedBox(width: 10),
            Text('Confirmação', style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Resumo dos dados cadastrados:'),
              const Divider(),
              _itemResumo('Nome', _nomeController.text),
              _itemResumo('E-mail', _emailController.text),
              _itemResumo('CPF', _cpfController.text),
              _itemResumo('Telefone', _telefoneController.text),
              _itemResumo('Nascimento', _dataNascController.text),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('EDITAR'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _limparFormulario();
              _mostrarSnackBar('Dados confirmados e salvos!', Colors.indigo);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo, foregroundColor: Colors.white),
            child: const Text('CONFIRMAR'),
          ),
        ],
      ),
    );
  }

  Widget _itemResumo(String label, String valor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: RichText(
        text: TextSpan(
          style: const TextStyle(color: Colors.black87),
          children: [
            TextSpan(text: '$label: ', style: const TextStyle(fontWeight: FontWeight.bold)),
            TextSpan(text: valor),
          ],
        ),
      ),
    );
  }

  void _limparFormulario() {
    _formKey.currentState!.reset();
    _nomeController.clear();
    _emailController.clear();
    _cpfController.clear();
    _telefoneController.clear();
    _dataNascController.clear();
    _senhaController.clear();
    _confirmarSenhaController.clear();
    setState(() {
      _termosAceitos = false;
      _emailErroAssincrono = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Cadastro de Usuário', style: GoogleFonts.outfit(fontWeight: FontWeight.w600)),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.indigo.shade900,
      ),
      extendBodyBehindAppBar: false,
      body: Container(
        decoration: BoxDecoration(
          color: Colors.grey.shade50,
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.disabled,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildHeader(),
                const SizedBox(height: 32),
                
                _buildTextField(
                  controller: _nomeController,
                  focusNode: _nomeFocus,
                  nextFocus: _emailFocus,
                  label: 'Nome Completo',
                  hint: 'Ex: João Silva',
                  icon: Icons.person_outline,
                  keyboardType: TextInputType.name,
                  validator: FormValidators.validarNome,
                ),

                _buildTextField(
                  controller: _emailController,
                  focusNode: _emailFocus,
                  nextFocus: _cpfFocus,
                  label: 'E-mail',
                  hint: 'usuario@exemplo.com',
                  icon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,
                  validator: FormValidators.validarEmail,
                  errorText: _emailErroAssincrono,
                  suffix: _emailVerificando 
                    ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                    : null,
                ),

                Row(
                  children: [
                    Expanded(
                      child: _buildTextField(
                        controller: _cpfController,
                        focusNode: _cpfFocus,
                        nextFocus: _telefoneFocus,
                        label: 'CPF',
                        hint: '000.000.000-00',
                        icon: Icons.badge_outlined,
                        keyboardType: TextInputType.number,
                        formatters: [_cpfMask],
                        validator: FormValidators.validarCPF,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _buildTextField(
                        controller: _dataNascController,
                        focusNode: _dataNascFocus,
                        nextFocus: _senhaFocus,
                        label: 'Nascimento',
                        hint: 'DD/MM/AAAA',
                        icon: Icons.calendar_today_outlined,
                        keyboardType: TextInputType.datetime,
                        formatters: [_dataMask],
                        validator: FormValidators.validarDataNascimento,
                      ),
                    ),
                  ],
                ),

                _buildTextField(
                  controller: _telefoneController,
                  focusNode: _telefoneFocus,
                  nextFocus: _dataNascFocus,
                  label: 'Telefone / WhatsApp',
                  hint: '(11) 98765-4321',
                  icon: Icons.phone_outlined,
                  keyboardType: TextInputType.number,
                  formatters: [_telMask],
                  validator: FormValidators.validarTelefone,
                ),

                _buildTextField(
                  controller: _senhaController,
                  focusNode: _senhaFocus,
                  nextFocus: _confirmarSenhaFocus,
                  label: 'Senha',
                  hint: 'Mínimo 6 caracteres',
                  icon: Icons.lock_outline,
                  obscure: !_senhaVisivel,
                  keyboardType: TextInputType.visiblePassword,
                  validator: FormValidators.validarSenha,
                  suffix: IconButton(
                    icon: Icon(_senhaVisivel ? Icons.visibility : Icons.visibility_off),
                    onPressed: () => setState(() => _senhaVisivel = !_senhaVisivel),
                  ),
                ),

                _buildTextField(
                  controller: _confirmarSenhaController,
                  focusNode: _confirmarSenhaFocus,
                  label: 'Confirmar Senha',
                  hint: 'Repita sua senha',
                  icon: Icons.lock_reset_outlined,
                  obscure: !_senhaVisivel,
                  keyboardType: TextInputType.visiblePassword,
                  validator: (v) => FormValidators.validarConfirmarSenha(v, _senhaController.text),
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => _submeterFormulario(),
                ),

                const SizedBox(height: 8),

                CheckboxListTile(
                  title: const Text('Aceito os Termos de Uso e Política de Privacidade', style: TextStyle(fontSize: 14)),
                  value: _termosAceitos,
                  onChanged: (val) => setState(() => _termosAceitos = val ?? false),
                  controlAffinity: ListTileControlAffinity.leading,
                  contentPadding: EdgeInsets.zero,
                  activeColor: Colors.indigo,
                ),

                const SizedBox(height: 32),

                ElevatedButton(
                  onPressed: _enviando ? null : _submeterFormulario,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo.shade700,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    elevation: 4,
                  ),
                  child: _enviando 
                    ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 3))
                    : const Text('CRIAR CONTA', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                ),
                
                const SizedBox(height: 50),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        Icon(Icons.person_add_rounded, size: 80, color: Colors.indigo.shade700),
        const SizedBox(height: 16),
        Text(
          'Bem-vindo!',
          style: GoogleFonts.outfit(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.indigo.shade900),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          'Preencha as informações abaixo para criar sua conta acadêmica gratuitamente.',
          style: GoogleFonts.outfit(fontSize: 16, color: Colors.grey.shade600),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required FocusNode focusNode,
    FocusNode? nextFocus,
    required String label,
    required String hint,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    bool obscure = false,
    String? Function(String?)? validator,
    List<MaskTextInputFormatter>? formatters,
    TextInputAction textInputAction = TextInputAction.next,
    void Function(String)? onSubmitted,
    Widget? suffix,
    String? errorText,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: TextFormField(
        controller: controller,
        focusNode: focusNode,
        keyboardType: keyboardType,
        obscureText: obscure,
        validator: validator,
        inputFormatters: formatters,
        textInputAction: textInputAction,
        onFieldSubmitted: onSubmitted ?? (nextFocus != null ? (v) => FocusScope.of(context).requestFocus(nextFocus) : null),
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          errorText: errorText,
          prefixIcon: Icon(icon, color: Colors.indigo),
          suffixIcon: suffix,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.indigo, width: 2),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.red, width: 1.5),
          ),
        ),
      ),
    );
  }
}
