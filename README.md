# Formulário de Cadastro Completo — Flutter

Aplicativo Flutter com um formulário de cadastro de usuário completo: validações síncronas e assíncronas, máscaras de entrada, controle de foco, estado de carregamento e resumo dos dados antes de confirmar.

Projeto acadêmico: **Atividade Prática 10** da disciplina de **Desenvolvimento Mobile** do curso de Análise e Desenvolvimento de Sistemas.

O projeto Flutter fica na pasta [`forms_flutter/`](forms_flutter).

## Campos e validações

As regras ficam em `lib/validators/form_validators.dart`.

| Campo | Regra |
| --- | --- |
| **Nome completo** | Obrigatório, com nome e sobrenome e pelo menos 3 caracteres |
| **E-mail** | Obrigatório, formato validado por expressão regular; verificação assíncrona de e-mail já cadastrado |
| **CPF** | Obrigatório, máscara `###.###.###-##`, exatamente 11 dígitos |
| **Data de nascimento** | Obrigatória, máscara `##/##/####`, formato DD/MM/AAAA, mês de 1 a 12, dia de 1 a 31 e ano entre 1900 e o ano atual |
| **Telefone / WhatsApp** | Obrigatório, máscara `(##) #####-####`, 10 ou 11 dígitos com DDD |
| **Senha** | Obrigatória, no mínimo 6 caracteres, com botão para mostrar ou ocultar |
| **Confirmar senha** | Obrigatória e igual à senha |
| **Termos de uso** | Checkbox que precisa estar marcado para enviar |

A validação dos campos acontece ao tocar em **Criar conta**.

## Fluxo de envio

1. **Criar conta** valida todo o formulário.
2. Se algo estiver errado, uma `SnackBar` vermelha explica o motivo: termos não aceitos, e-mail já em uso ou campos inválidos.
3. Se estiver tudo certo, o botão mostra um `CircularProgressIndicator` e fica desabilitado durante 2 segundos (envio simulado).
4. Aparece uma `SnackBar` verde de sucesso e um `AlertDialog` com o resumo dos dados (nome, e-mail, CPF, telefone e nascimento).
5. **Editar** fecha o diálogo e mantém os dados; **Confirmar** limpa o formulário e mostra a mensagem final.

### Verificação assíncrona de e-mail

Ao sair do campo de e-mail (perda de foco), o app simula uma consulta ao servidor com 1 segundo de espera, mostrando um indicador de carregamento no próprio campo. Os e-mails `admin@teste.com` e `user@teste.com` são tratados como já cadastrados e geram o erro "Este e-mail já está em uso".

## Conceitos de Flutter praticados

- **Formulários:** `Form`, `GlobalKey<FormState>`, `TextFormField`, validadores reutilizáveis e `CheckboxListTile`.
- **Máscaras de entrada** com o pacote `mask_text_input_formatter`.
- **Controle de foco:** um `FocusNode` por campo, `TextInputAction.next` e `requestFocus` para avançar pelo teclado, e listener de foco para a validação assíncrona.
- **Estado** com `StatefulWidget`/`setState` (carregando, verificando e-mail, senha visível, termos aceitos).
- **Operações assíncronas** simuladas com `Future.delayed`.
- **Feedback ao usuário** com `SnackBar` colorida e `AlertDialog` não descartável por toque fora.
- **Gestão de memória:** `dispose()` de todos os `TextEditingController` e `FocusNode`.
- **Layout rolável** com `SingleChildScrollView`, para o teclado não cobrir os campos.
- **Tema Material 3** com tipografia Outfit via `google_fonts`.

## Estrutura

```
forms_flutter/lib/
├── main.dart                     # Tema (Material 3 + fonte Outfit)
├── screens/
│   └── cadastro_screen.dart      # Formulário, foco, máscaras e fluxo de envio
└── validators/
    └── form_validators.dart      # Regras de validação de cada campo
```

## Como rodar

Pré-requisito: [Flutter](https://docs.flutter.dev/get-started/install) instalado e um emulador ou aparelho configurado.

```bash
git clone https://github.com/JhonathannHenrique/Formulario-Flutter.git
cd Formulario-Flutter/forms_flutter
flutter pub get
flutter run
```

## Pacotes

- [mask_text_input_formatter](https://pub.dev/packages/mask_text_input_formatter): máscaras de CPF, telefone e data
- [google_fonts](https://pub.dev/packages/google_fonts): fonte Outfit

---

**Autor:** Jhonathan Henrique · [jhonathanhenrique.com.br](https://jhonathanhenrique.com.br) · [LinkedIn](https://www.linkedin.com/in/jhonathannhenrique/)
