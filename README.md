# Atividade Prática: Formulário de Cadastro Completo

Aplicativo Flutter desenvolvido como requisito da atividade prática da disciplina de Desenvolvimento para Dispositivos Móveis (5ª Fase - Análise e Desenvolvimento de Sistemas). O objetivo central do projeto é demonstrar o domínio sobre formulários, validações (síncronas e assíncronas), gerenciamento de foco e feedback visual.

## 🚀 Funcionalidades Implementadas

O projeto atende a todos os requisitos obrigatórios e bônus propostos:

- **Form e GlobalKey:** Gerenciamento de estado do formulário centralizado.
- **Validação de 8 Campos:** Nome, Email, CPF, Telefone, Data de Nascimento, Senhas e Termos de Uso.
- **Gerenciamento de Foco:** Navegação fluida entre os campos utilizando `FocusNode` e `textInputAction: TextInputAction.next`.
- **Validadores Customizados:** Funções modulares separadas da UI para manter o código limpo.
- **Feedback Visual (SnackBar):** Alertas coloridos para sucesso (verde) e erro (vermelho).
- **Loading State:** Bloqueio do botão principal e exibição de `CircularProgressIndicator` durante o envio.
- **[BÔNUS] Validação Assíncrona:** Simulação de requisição à API ao tirar o foco do campo de email para verificar se o endereço já está em uso (ex: `admin@senac.br`).
- **[BÔNUS] Máscaras de Entrada:** Formatação automática em tempo real para os campos de CPF e Telefone utilizando o pacote `mask_text_input_formatter`.
- **[BÔNUS] Dialog de Confirmação:** Exibição de um `AlertDialog` com o resumo dos dados validados após o sucesso do cadastro.

## 📸 Demonstração da Interface

Abaixo estão os registros do formulário em funcionamento:

### 1. Formulário Preenchido e Validado
![Formulário Preenchido](img/form_preenchido.png)

### 2. Validação de Erro e SnackBar
![Erro de Validação](img/form_erro.png)

### 3. Dialog de Confirmação (Sucesso)
![Dialog de Confirmação](img/dialog_sucesso.png)

## 🛠️ Como executar o projeto

1. Certifique-se de ter o Flutter SDK instalado em sua máquina.
2. Clone este repositório:
   ```bash
   git clone https://github.com/FelipeFernando04/formsFlutter