# Catálogo de Produtos: Aplicação Móvel CRUD com Flutter, MVVM, Provider e API REST (Firebase)

**Instituição:** Instituto Federal de Educação, Ciência e Tecnologia Goiano – Campus Urutaí  
**Curso:** Bacharelado em Sistemas de Informação  
**Disciplina:** Desenvolvimento para Dispositivos Móveis  
**Docente:** Prof. Dr. Júnio César de Lima  
**Discente:** Cristian Martins Fernandes  
**Ano:** 2026  

---

## 1. Resumo

Este trabalho apresenta o desenvolvimento de uma aplicação móvel multiplataforma em **Flutter** para gerenciamento de um catálogo de produtos, implementando operações completas de **CRUD** (*Create, Read, Update, Delete*) integradas a uma API REST hospedada no **Firebase Realtime Database**. O projeto adota a arquitetura **MVVM (Model-View-ViewModel)** combinada ao pacote **Provider** para gerenciamento de estado reativo, além de empregar navegação por abas, listas dinâmicas com gestos interativos, validação rigorosa de formulários e persistência local de preferências do usuário.

---

## 2. Introdução e Contextualização

No desenvolvimento moderno de aplicações móveis, a manutenção do estado compartilhado entre múltiplas telas e a comunicação assíncrona com serviços externos representam desafios centrais de engenharia de software. Abordagens baseadas exclusivamente em estado local (como o uso isolado de `setState()`) tendem a misturar regras de negócio com a camada de apresentação, dificultando a escalabilidade, a manutenção e a testabilidade do sistema.

Diante desse cenário, este projeto aplica o princípio da separação de responsabilidades (*Separation of Concerns*), estruturando o aplicativo em camadas bem definidas e utilizando uma fonte de dados remota via protocolo HTTP, garantindo sincronização consistente entre a interface gráfica e o servidor.

---

## 3. Objetivos

### 3.1 Objetivo Geral
Desenvolver um aplicativo móvel funcional em Flutter que realize o consumo de uma API REST para operações de CRUD, aplicando boas práticas de arquitetura de software e os conceitos fundamentais de desenvolvimento móvel abordados em sala de aula.

### 3.2 Objetivos Específicos
* Estruturar o código-fonte seguindo o padrão arquitetural **MVVM (Model-View-ViewModel)**;
* Centralizar e gerenciar o estado da aplicação de forma reativa utilizando o pacote **Provider** (`ChangeNotifier` e `MultiProvider`);
* Integrar a aplicação ao **Firebase Realtime Database** via requisições HTTP (`GET`, `POST`, `PUT` e `DELETE`) com serialização e desserialização JSON;
* Implementar navegação por abas inferiores (`BottomNavigationBar`) e navegação imperativa entre telas (`Navigator.push` e `Navigator.pop`);
* Construir listas dinâmicas otimizadas com `ListView.separated` e exclusão por gesto com `Dismissible`;
* Aplicar validação de entradas em formulários utilizando `Form`, `GlobalKey<FormState>` e `TextFormField`;
* Persistir preferências locais do usuário (Modo Claro/Escuro) utilizando `shared_preferences`.

---

## 4. Metodologia e Arquitetura do Sistema

O desenvolvimento seguiu uma abordagem incremental e modular, fundamentada no padrão **MVVM** com **fluxo de dados unidirecional**, no qual a interface é reconstruída declarativamente em função do estado atual (`UI = f(state)`):

1. **Camada Model (`models/` e `services/`):**
   * `Produto`: Classe de entidade imutável que representa o domínio da aplicação, contendo os métodos `fromJson` (construtor de fábrica) e `toJson` para conversão entre objetos Dart e mapas JSON.
   * `ProdutoService`: Responsável exclusivamente pela comunicação HTTP com os endpoints REST do Firebase Realtime Database, isolando a lógica de rede da interface.
2. **Camada ViewModel (`viewmodels/`):**
   * `ProdutoViewModel`: Estende `ChangeNotifier`, consome o `ProdutoService`, gerencia os estados de carregamento (`isLoading`), erros (`erro`) e a lista imutável de produtos (`List.unmodifiable`), notificando os ouvintes via `notifyListeners()`.
   * `TemaViewModel`: Gerencia o estado global do tema da aplicação e realiza a persistência assíncrona da preferência no dispositivo via `shared_preferences`.
3. **Camada View (`views/`):**
   * Composta por widgets enxutos e livres de regras de negócio. Consome os estados reativos através de `context.watch<T>()` e dispara ações para os ViewModels utilizando `context.read<T>()`, evitando reconstruções desnecessárias da árvore de widgets.

---

## 5. Tecnologias e Ferramentas Utilizadas

| Categoria | Tecnologia / Ferramenta | Finalidade |
| :--- | :--- | :--- |
| **Framework & Linguagem** | Flutter / Dart | Desenvolvimento da interface declarativa e lógica do aplicativo |
| **IDE** | Visual Studio Code | Ambiente de desenvolvimento, depuração e versionamento |
| **Backend / API REST** | Firebase Realtime Database | Armazenamento em nuvem e exposição de endpoints REST (`.json`) |
| **Comunicação HTTP** | `http` | Execução de requisições assíncronas (`GET`, `POST`, `PUT`, `DELETE`) |
| **Gerenciamento de Estado** | `provider` | Injeção de dependências e observação reativa dos ViewModels |
| **Persistência Local** | `shared_preferences` | Armazenamento chave-valor para preferência de tema (Modo Escuro) |
| **Versionamento** | Git / GitHub | Controle de versão e hospedagem do código-fonte |

---

## 6. Estrutura do Projeto

```text
lib/
├── models/
│   └── produto.dart            # Modelo de dados e serialização JSON
├── services/
│   └── produto_service.dart    # Consumo da API REST do Firebase (CRUD)
├── viewmodels/
│   ├── produto_viewmodel.dart  # Gerenciamento de estado e regras de negócio dos produtos
│   └── tema_viewmodel.dart     # Gerenciamento de estado e persistência do tema
├── views/
│   ├── home_page.dart          # Navegação por abas (Catálogo, Resumo e Ajustes)
│   └── produto_form_page.dart  # Formulário validado para cadastro e edição
└── main.dart                   # Ponto de entrada e injeção global via MultiProvider
```

---

## 7. Funcionalidades Implementadas

* **Aba Catálogo (Listagem e CRUD):** Exibe os produtos recuperados da API em um `ListView.separated`. Permite atualizar a listagem manualmente, adicionar novos produtos via `FloatingActionButton`, editar itens existentes clicando no ícone de edição e remover registros arrastando o card para a esquerda (`Dismissible`) com feedback visual via `SnackBar`.
* **Formulário com Validação:** Utiliza `Form` e `GlobalKey<FormState>` para impedir o envio de nomes vazios ou muito curtos, além de validar se o preço informado é um valor numérico positivo (aceitando vírgula ou ponto). Inclui seleção de categoria via `DropdownButtonFormField`.
* **Aba Resumo:** Demonstra o compartilhamento reativo de estado com `Provider`, exibindo em tempo real a quantidade total de itens cadastrados e o valor total acumulado em estoque, atualizados automaticamente a cada operação CRUD.
* **Aba Ajustes:** Permite alternar entre o Tema Claro e o Tema Escuro, salvando a escolha localmente no dispositivo para que seja mantida ao reiniciar o aplicativo.

---

## 8. Como Executar o Projeto

### Pré-requisitos
* [Flutter SDK](https://docs.flutter.dev/get-started/install) instalado e configurado;
* Emulador Android, dispositivo físico conectado ou navegador Chrome;
* Um projeto configurado no **Firebase Realtime Database** em modo de teste.

### Passo a passo
1. Clone este repositório:
   ```bash
   git clone [https://github.com/SEU_USUARIO/SEU_REPOSITORIO.git](https://github.com/SEU_USUARIO/SEU_REPOSITORIO.git)
   ```
2. Acesse a pasta do projeto:
   ```bash
   cd SEU_REPOSITORIO
   ```
3. Instale as dependências:
   ```bash
   flutter pub get
   ```
4. No arquivo `lib/services/produto_service.dart`, substitua a variável `baseUrl` pela URL do seu Firebase Realtime Database.
5. Execute a aplicação:
   ```bash
   flutter run
   ```
