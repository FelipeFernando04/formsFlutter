import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import '../validators/form_validators.dart';

class CadastroScreen extends StatefulWidget {
  const CadastroScreen({super.key});

  @override
  State<CadastroScreen> createState() => _CadastroScreenState();
}

class _CadastroScreenState extends State<CadastroScreen> {
  final _formKey = GlobalKey<FormState>();

  // Controladores
  final _nomeController = TextEditingController();
  final _emailController = TextEditingController();
  final _cpfController = TextEditingController();
  final _telefoneController = TextEditingController();
  final _dataNascimentoController = TextEditingController();
  final _senhaController = TextEditingController();
  final _confirmarSenhaController = TextEditingController();

  // FocusNodes para navegação
  final _nomeFocus = FocusNode();
  final _emailFocus = FocusNode();
  final _cpfFocus = FocusNode();
  final _telefoneFocus = FocusNode();
  final _dataNascimentoFocus = FocusNode();
  final _senhaFocus = FocusNode();
  final _confirmarSenhaFocus = FocusNode();

  // Estados
  bool _enviando = false;
  bool _aceitaTermos = false;
  bool _verificandoEmail = false;
  String? _emailErroAsync;

  // Lista hardcoded para o bônus de validação assíncrona
  final List<String> _emailsCadastrados = ['admin@senac.br', 'teste@teste.com'];

  // Máscaras
  final _cpfMask = MaskTextInputFormatter(mask: '###.###.###-##', filter: {"#": RegExp(r'[0-9]')});
  final _telefoneMask = MaskTextInputFormatter(mask: '(##) #####-####', filter: {"#": RegExp(r'[0-9]')});
  final _dataMask = MaskTextInputFormatter(mask: '##/##/####', filter: {"#": RegExp(r'[0-9]')});

  @override
  void initState() {
    super.initState();
    //Listener no FocusNode do email para validar ao sair do campo
    _emailFocus.addListener(() {
      if (!_emailFocus.hasFocus && _emailController.text.isNotEmpty) {
        _verificarEmailAssincrono(_emailController.text);
      }
    });
  }

  //Prevenção de vazamento de memória (Requisito)
  @override
  void dispose() {
    _nomeController.dispose();
    _emailController.dispose();
    _cpfController.dispose();
    _telefoneController.dispose();
    _dataNascimentoController.dispose();
    _senhaController.dispose();
    _confirmarSenhaController.dispose();

    _nomeFocus.dispose();
    _emailFocus.dispose();
    _cpfFocus.dispose();
    _telefoneFocus.dispose();
    _dataNascimentoFocus.dispose();
    _senhaFocus.dispose();
    _confirmarSenhaFocus.dispose();
    super.dispose();
  }

  // Validação Assíncrona simulando API
  Future<void> _verificarEmailAssincrono(String email) async {
    setState(() {
      _verificandoEmail = true;
      _emailErroAsync = null;
    });

    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _verificandoEmail = false;
      if (_emailsCadastrados.contains(email.toLowerCase())) {
        _emailErroAsync = 'Este email já está em uso!';
      }
    });
  }

  void _enviarFormulario() async {
    // Valida o formulário inteiro de forma síncrona
    final isFormValido = _formKey.currentState!.validate();

    if (!isFormValido || !_aceitaTermos || _emailErroAsync != null) {
      // Requisito: SnackBar Vermelho
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Corrija os erros do formulário e aceite os termos.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Requisito: Loading State
    setState(() => _enviando = true);
    
    // Simulando tempo de resposta da API
    await Future.delayed(const Duration(seconds: 2));
    
    if (mounted) {
      setState(() => _enviando = false);
      
      // Requisito: SnackBar Verde
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Cadastro realizado com sucesso!'),
          backgroundColor: Colors.green,
        ),
      );

      _mostrarDialogConfirmacao();
    }
  }

  // Bônus: Dialog de Confirmação
  void _mostrarDialogConfirmacao() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: const Text('Confirmação de Dados'),
          content: SingleChildScrollView(
            child: ListBody(
              children: [
                Text('Nome: ${_nomeController.text}'),
                Text('Email: ${_emailController.text}'),
                Text('CPF: ${_cpfController.text}'),
                Text('Telefone: ${_telefoneController.text}'),
                Text('Data: ${_dataNascimentoController.text}'),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(), // Edita (fecha)
              child: const Text('Editar'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.of(context).pop();
                _formKey.currentState?.reset(); // Limpa form
                setState(() => _aceitaTermos = false);
              },
              child: const Text('Confirmar'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cadastro de Usuário'),
        centerTitle: true,
      ),
      body: SingleChildScrollView( // Evita que o teclado cubra a tela
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // 1. Nome
              TextFormField(
                controller: _nomeController,
                focusNode: _nomeFocus,
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.name,
                decoration: const InputDecoration(
                  labelText: 'Nome Completo',
                  prefixIcon: Icon(Icons.person),
                  hintText: 'Digite seu nome completo',
                  border: OutlineInputBorder(),
                ),
                validator: FormValidators.validarNome,
                onFieldSubmitted: (_) => _emailFocus.requestFocus(), // Pula para próximo
              ),
              const SizedBox(height: 16),

              // 2. Email (Com Validação Assíncrona no sufixo)
              TextFormField(
                controller: _emailController,
                focusNode: _emailFocus,
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  labelText: 'Email',
                  prefixIcon: const Icon(Icons.email),
                  hintText: 'exemplo@dominio.com',
                  border: const OutlineInputBorder(),
                  errorText: _emailErroAsync,
                  suffixIcon: _verificandoEmail
                      ? const Padding(
                          padding: EdgeInsets.all(12.0),
                          child: SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        )
                      : null,
                ),
                validator: FormValidators.validarEmail,
                onFieldSubmitted: (_) => _cpfFocus.requestFocus(),
              ),
              const SizedBox(height: 16),

              // 3. CPF (Com máscara)
              TextFormField(
                controller: _cpfController,
                focusNode: _cpfFocus,
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.number,
                inputFormatters: [_cpfMask],
                decoration: const InputDecoration(
                  labelText: 'CPF',
                  prefixIcon: Icon(Icons.badge),
                  hintText: 'XXX.XXX.XXX-XX',
                  border: OutlineInputBorder(),
                ),
                validator: FormValidators.validarCPF,
                onFieldSubmitted: (_) => _telefoneFocus.requestFocus(),
              ),
              const SizedBox(height: 16),

              // 4. Telefone (Com máscara)
              TextFormField(
                controller: _telefoneController,
                focusNode: _telefoneFocus,
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.phone,
                inputFormatters: [_telefoneMask],
                decoration: const InputDecoration(
                  labelText: 'Telefone',
                  prefixIcon: Icon(Icons.phone),
                  hintText: '(XX) XXXXX-XXXX',
                  border: OutlineInputBorder(),
                ),
                validator: FormValidators.validarTelefone,
                onFieldSubmitted: (_) => _dataNascimentoFocus.requestFocus(),
              ),
              const SizedBox(height: 16),

              // 5. Data de Nascimento
              TextFormField(
                controller: _dataNascimentoController,
                focusNode: _dataNascimentoFocus,
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.datetime,
                inputFormatters: [_dataMask],
                decoration: const InputDecoration(
                  labelText: 'Data de Nascimento',
                  prefixIcon: Icon(Icons.calendar_today),
                  hintText: 'DD/MM/AAAA',
                  border: OutlineInputBorder(),
                ),
                validator: FormValidators.validarData,
                onFieldSubmitted: (_) => _senhaFocus.requestFocus(),
              ),
              const SizedBox(height: 16),

              // 6. Senha
              TextFormField(
                controller: _senhaController,
                focusNode: _senhaFocus,
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.visiblePassword,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Senha',
                  prefixIcon: Icon(Icons.lock),
                  hintText: 'Mínimo de 6 caracteres',
                  border: OutlineInputBorder(),
                ),
                validator: FormValidators.validarSenha,
                onFieldSubmitted: (_) => _confirmarSenhaFocus.requestFocus(),
              ),
              const SizedBox(height: 16),

              // 7. Confirmar Senha
              TextFormField(
                controller: _confirmarSenhaController,
                focusNode: _confirmarSenhaFocus,
                textInputAction: TextInputAction.done, // Último campo de texto
                keyboardType: TextInputType.visiblePassword,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Confirmar Senha',
                  prefixIcon: Icon(Icons.lock_outline),
                  hintText: 'Repita a senha digitada',
                  border: OutlineInputBorder(),
                ),
                validator: (value) => FormValidators.validarConfirmarSenha(value, _senhaController.text),
              ),
              const SizedBox(height: 16),

              // 8. Checkbox Termos de Uso
              CheckboxListTile(
                title: const Text('Aceito os termos de uso e política de privacidade.'),
                value: _aceitaTermos,
                onChanged: (value) {
                  setState(() {
                    _aceitaTermos = value ?? false;
                  });
                },
                controlAffinity: ListTileControlAffinity.leading,
                subtitle: !_aceitaTermos 
                  ? const Text('Obrigatório para prosseguir', style: TextStyle(color: Colors.red, fontSize: 12))
                  : null,
              ),
              const SizedBox(height: 24),

              // Botão de Envio (com Loading State desabilitando o botão)
              SizedBox(
                width: double.infinity,
                height: 50,
                child: FilledButton(
                  onPressed: _enviando ? null : _enviarFormulario,
                  child: _enviando
                      ? const SizedBox(
                          height: 24,
                          width: 24,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : const Text('CADASTRAR', style: TextStyle(fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}