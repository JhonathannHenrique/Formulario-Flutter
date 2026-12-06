# Atividade Prática 10 - Formulário de Cadastro Completo

Este projeto consiste em uma aplicação Flutter desenvolvida para a disciplina de Desenvolvimento Mobile. O objetivo principal é demonstrar a implementação de um formulário de cadastro robusto, focando em validações síncronas e assíncronas, gerenciamento avançado de foco, experiência do usuário (UX) e melhores práticas de desenvolvimento com Dart/Flutter.

---

## ✅ Funcionalidades Implementadas (Obrigatórias)

### 1. Estrutura do Formulário
- **Form & GlobalKey**: Utilização de um widget `Form` para envolver todos os campos, permitindo a validação e o controle do estado global através de uma `GlobalKey<FormState>`.
- **SingleChildScrollView**: Implementado para garantir que o formulário seja rolável, evitando erros de overflow e garantindo que o teclado nativo não cubra os campos de entrada.

### 2. Campos e Validações
O formulário conta com 8 campos essenciais, cada um com suas regras de validação específicas:
- **Nome completo**: Obrigatório, exige no mínimo 3 caracteres e pelo menos um sobrenome.
- **E-mail**: Validação de formato (presença de '@' e '.').
- **CPF**: Obrigatório, validado para conter exatamente 11 dígitos numéricos após a máscara.
- **Telefone**: Obrigatório, configurado para o padrão brasileiro com DDD.
- **Data de nascimento**: Validação de formato (DD/MM/AAAA) e consistência de datas.
- **Senha**: Campo seguro (`obscureText`), exigindo no mínimo 6 caracteres.
- **Confirmar senha**: Verificação em tempo real para garantir igualdade com o campo anterior.
- **Termos de uso**: Checkbox obrigatório que deve estar marcado para permitir a submissão.

### 3. Gerenciamento de Foco e Memória
- **FocusNodes**: Cada campo possui seu próprio `FocusNode`, permitindo um controle granulado do foco.
- **Auto-focus Flow**: Uso de `textInputAction: TextInputAction.next` para que o botão "Próximo" do teclado mova o foco automaticamente para o campo seguinte.
- **Prevenção de Vazamentos**: Implementação rigorosa do método `dispose()` para destruir todos os `TextEditingController` e `FocusNode` quando a tela é removida da árvore de widgets.

### 4. Feedback e UI
- **SnackBar**: Mensagens dinâmicas exibidas na parte inferior:
  - **Verde**: Sucesso ao validar e enviar o formulário.
  - **Vermelho**: Alertas de erros de validação ou campos pendentes.
- **Estado de Loading**: Durante a simulação de envio, o botão de cadastro exibe um `CircularProgressIndicator` e é desabilitado para evitar cliques duplos.

---

## 🌟 Funcionalidades Extras (Bônus)

### Validação Assíncrona de E-mail
Implementada uma lógica que simula uma consulta ao servidor ao sair do campo de e-mail. Caso o e-mail digitado seja `admin@teste.com` ou `user@teste.com`, o sistema retorna um erro de "E-mail já cadastrado". Durante a verificação, um indicador de carregamento é mostrado no `suffixIcon` do campo.

### Máscaras de Entrada Inteligentes
Integração com pacote externo para formatação em tempo real dos campos:
- **CPF**: `XXX.XXX.XXX-XX`
- **Telefone**: `(XX) XXXXX-XXXX`
- **Data de Nascimento**: `XX/XX/XXXX`

### Dialog de Confirmação e Resumo
Após o preenchimento bem-sucedido, um `AlertDialog` é apresentado ao usuário exibindo um resumo detalhado dos dados digitados. O usuário tem as opções de:
- **Editar**: Fecha o diálogo e retorna ao formulário sem perder os dados.
- **Confirmar**: Limpa o formulário e exibe uma mensagem final de sucesso.

---

## 🛠 Tecnologias e Pacotes

- **Flutter / Dart**
- **google_fonts**: Para tipografia moderna (Fonte: *Outfit*).
- **mask_text_input_formatter**: Para gerenciamento de máscaras de entrada.

---

## 🚀 Como Executar o Projeto

1. Certifique-se de ter o ambiente Flutter configurado em sua máquina.
2. Clone ou baixe este repositório.
3. No terminal, dentro da pasta do projeto, execute:
   ```bash
   flutter pub get
   ```
4. Execute o aplicativo:
   ```bash
   flutter run
   ```

---

## 👥 Desenvolvedores

- Jhonathan Henrique · [jhonathanhenrique.com.br](https://jhonathanhenrique.com.br) · [LinkedIn](https://www.linkedin.com/in/jhonathannhenrique/)

Documentação completa e atualizada no [README da raiz do repositório](../README.md).
