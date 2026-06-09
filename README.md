# PAC — Programa de Automação Comercial

> Sistema de gestão comercial em modo texto, desenvolvido em CA-Clipper para MS-DOS / Windows 9x, circa 1997.

O PAC é uma aplicação ERP completa para pequenas empresas brasileiras. Cobre todo o ciclo comercial: cadastros, compras, vendas, contas a receber, contas a pagar e fechamento mensal — tudo em uma interface de terminal 80×25, operada por teclado, com dados armazenados em arquivos `.DBF`.

> [!NOTE]
> Este é um projeto histórico. O compilador alvo é o CA-Clipper 5.x, com execução em MS-DOS ou Windows 9x. Para rodar em hardware moderno, utilize o emulador [DOSBox-X](https://dosbox-x.com/).

---

## Funcionalidades

- **Cadastros** — clientes, produtos e fornecedores com CRUD completo e busca indexada por código, nome e CGC/CNPJ
- **Compras** — entrada e devolução de mercadorias com rastreamento de nota fiscal
- **Vendas** — tela de PDV com até 30 itens por nota, suporte a bônus e trocas
- **Contas a receber** — cadastro de títulos, parcelamento e consulta de títulos pagos
- **Contas a pagar** — cadastro de duplicatas de fornecedores e consulta de pagamentos efetuados
- **Estoque** — saldo em tempo real com limites mínimo e máximo configuráveis e gráfico de saídas mensais
- **Fechamento mensal** — apuração automática de vendas por produto e por período
- **Relatórios** — impressão de listagem de produtos ordenada por código, descrição ou fornecedor
- **Gestão de usuários** — controle de acesso por senha numérica com nível de permissão
- **Calculadora** — disponível em qualquer tela via tecla de atalho (F10)
- **Auto-inicialização** — todos os arquivos de dados são criados automaticamente na primeira execução

---

## Telas
![Menu principal](docs/VirtualBox_FreeDOS%201.4_PAC_menu_principal.png)

![Cadastro de Produtos](docs/VirtualBox_FreeDOS%201.4_PAC_cadastro_produtos.png)

![Relatórios](docs/VirtualBox_FreeDOS%201.4_PAC_Menu_relatorios.png)

---


## Arquitetura

A aplicação é escrita integralmente em **CA-Clipper 5.x** (dialeto xBase). Os dados são persistidos em arquivos **dBase III `.DBF`**, indexados com arquivos **`.NTX`**. Não há camada de rede ou servidor central; a aplicação roda localmente contra os arquivos no diretório de trabalho.

```
┌─────────────────────────────────────────────────────────┐
│                  PAC.PRG  (ponto de entrada)            │
│  • Cria todos os arquivos DBF/NTX ausentes              │
│  • Verifica situação do fechamento mensal               │
│  • Inicia PCMENUPR.PRG (menu principal)                 │
└──────────────────────────┬──────────────────────────────┘
                           │
        ┌──────────────────┼──────────────────┐
        ▼                  ▼                  ▼
   Cadastros          Movimentação        Financeiro
   ─────────          ────────────        ──────────
   PCCLIEBR           PCENTRAD            PCCRECBR
   PCPRODBR           PCVENDAS            PCCPAGBR
   PCFORNBR                               PCPGEFET
                                          PCTITPAG
```

### Convenção de nomenclatura dos arquivos

| Sufixo | Finalidade |
|---|---|
| `PC*BR.PRG` | Navegação / listagem (browse) |
| `PC*IN.PRG` | Inclusão de registro |
| `PC*AL.PRG` | Alteração de registro |
| `PC*EX.PRG` | Exclusão de registro |
| `PC*BA.PRG` | Baixa (liquidação / confirmação de pagamento) |

---

## Estrutura dos arquivos de dados

Todos os arquivos são criados automaticamente pelo `PAC.PRG` na primeira execução.

| Arquivo | Descrição | Campos-chave |
|---|---|---|
| `pcclie01.dbf` | Clientes | `codcli`, `nomcli`, `cgccli` (CPF/CNPJ) |
| `pcprod01.dbf` | Produtos | `codpro`, `despro`, `preven`, `precus`, `estpro` |
| `pcforn01.dbf` | Fornecedores | `cgcfor`, `razfor` |
| `pccrec01.dbf` | Contas a receber | `num_nfsc`, `cod_clie`, `dta_venc`, `val_parc` |
| `pccpag01.dbf` | Contas a pagar | `num_nfsc`, `cgc_forn`, `dta_venc`, `val_parc` |
| `pccaixa1.dbf` | Recebimentos (caixa) | `num_nfsc`, `dta_pagt`, `val_pago` |
| `pcpgefe1.dbf` | Pagamentos efetuados | `num_nfsc`, `dta_pagt`, `val_pago` |
| `pciteven.dbf` | Itens de venda | `num_nfsc`, `cod_prod`, `qtd_prod` |
| `pciteent.dbf` | Itens de entrada | `num_nfsc`, `cod_prod`, `qtd_prod` |
| `pcnfsc.dbf` | Sequência de notas fiscais | `nfsc` |
| `pcfechme.dbf` | Registro de fechamentos mensais | `dtfech` |
| `pcfemens.dbf` | Totais de vendas mensais | `codpro`, `qtvend`, `mesfec` |

---

## Compilação

### Requisitos

- **CA-Clipper 5.2e** — ou compilador compatível, como o [Harbour Project](https://harbour.github.io/) para uma recompilação moderna
- **Linker** — RTLINK ou [BLINKER](https://www.blinker.com/)
- MS-DOS 6.x, Windows 95/98 ou emulador DOS como o [DOSBox-X](https://dosbox-x.com/)

### Compilar os fontes

Compile cada `.PRG` gerando o respectivo `.OBJ`:

```bat
CLIPPER PAC.PRG /N /W
CLIPPER PCMENUPR.PRG /N /W
CLIPPER PCVENDAS.PRG /N /W
CLIPPER PCVENDA1.PRG /N /W
CLIPPER PCENTRAD.PRG /N /W
REM ... repetir para todos os demais arquivos .PRG
```

### Linkeditar

```bat
RTLINK FILE PAC, PCMENUPR, PCVENDAS, PCVENDA1, PCENTRAD, ^
  PCCLIEBR, PCCLIEIN, PCCLIEAL, PCCLIEEX, ^
  PCPRODBR, PCPRODIN, PCPRODAL, PCPRODEX, ^
  PCFORNBR, PCFORNIN, PCFORNAL, PCFORNEX, ^
  PCCRECBR, PCCRECIN, PCCRECAL, PCCRECEX, PCCRECBA, ^
  PCCPAGBR, PCCPAGIN, PCCPAGAL, PCCPAGEX, PCCPAGBA, PPCPAGBA, ^
  PCPGEFET, PCTITPAG, PCATCUST, PCFEMENS, PCFECHME, ^
  PCMANUTE, PCRELPRO, PCCONCUS, ^
  PCUSUABR, PCUSUAIN, ^
  CALC, EXT, SENHA ^
  LIB CLIPPER, EXTEND
```

O resultado é o executável `PAC.EXE`.

> [!TIP]
> Para compilar com o [Harbour](https://harbour.github.io/), substitua `CLIPPER` por `hbmk2` e ajuste a etapa de linkedição. A grande maioria dos `.PRG` é compatível com ajustes mínimos.

---

## Execução

1. Copie `PAC.EXE` para o diretório que irá conter os arquivos de dados.
2. Execute `PAC.EXE` a partir de um prompt DOS (ou DOSBox-X).
3. Na primeira execução, todos os arquivos `.DBF` e `.NTX` são criados automaticamente no diretório corrente.
4. Cadastre o primeiro usuário em **Manutenção do Sistema → Usuários** antes de utilizar o sistema.

```
PAC - Programa de Automacao Comercial - Ver.DEMO          01/10/1997
░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░
░  Cadastros              ░
░  Entradas e Saidas      ░
░  Contas a Receber       ░
░  Contas a Pagar         ░
░  Estoque                ░
░  Relatorios             ░
░  Manutencao do Sistema  ░
░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░
```

---

## Estrutura do projeto

```
.
├── PAC.PRG            # Ponto de entrada — cria os DBFs, inicia o menu principal
├── PCMENUPR.PRG       # Menu principal e navegação
├── PCVENDAS.PRG       # Saída de mercadorias (PDV)
├── PCVENDA1.PRG       # Saída de mercadorias (fluxo alternativo/estendido)
├── PCENTRAD.PRG       # Entrada de mercadorias (compras e devoluções)
├── PCCLIE*.PRG        # Gestão de clientes (naveg./inclusão/alteração/exclusão)
├── PCPROD*.PRG        # Gestão de produtos
├── PCFORN*.PRG        # Gestão de fornecedores
├── PCCREC*.PRG        # Contas a receber
├── PCCPAG*.PRG        # Contas a pagar
├── PCPGEFET.PRG       # Consulta de pagamentos efetuados
├── PCTITPAG.PRG       # Consulta de títulos pagos
├── PCATCUST.PRG       # Atualização de preços e custos de produtos
├── PCCONCUS.PRG       # Consulta de movimentação de estoque mensal
├── PCFEMENS.PRG       # Fechamento mensal
├── PCMANUTE.PRG       # Manutenção do sistema (reindexação, fechamento)
├── PCRELPRO.PRG       # Relatório de produtos (impressão)
├── PCUSUABR.PRG       # Gestão de usuários (navegação)
├── PCUSUAIN.PRG       # Cadastro de usuários
├── CALC.PRG           # Calculadora em tela (atalho global)
├── EXT.PRG            # Função de valor por extenso (impressão de notas)
├── SENHA.PRG          # Tela de digitação de senha
└── *.DBF / *.NTX      # Arquivos de dados em tempo de execução (auto-gerados, ignorados pelo git)
```

---

## Observações de segurança

> [!WARNING]
> Este código foi escrito em 1997 e contém limitações de segurança inerentes à época. Não exponha a aplicação em rede nem utilize-a para processar dados reais de clientes sem antes endereçar os pontos abaixo.

| Severidade | Problema | Local |
|---|---|---|
| Alta | Senhas armazenadas com codificação aritmética reversível — não é um hash | `PCUSUAIN.PRG` — função `CONVSEN()` |
| Média | Arquivos `.DBF` sem criptografia em disco — contêm dados pessoais (nome, CPF/CNPJ, endereço, telefone) | `pcclie01.dbf`, `pcforn01.dbf` |
