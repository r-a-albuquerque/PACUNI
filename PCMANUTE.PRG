form_tela()
if opmanu=1
   cabecalho(" Manuten‡ao do Sistema - Indexa‡ao")
   confirma(" Deseja efetuar indexa‡ao dos arquivos de dados? <S/N> ")
   setcolor(cor)
   if wconf="N"
      return
   endif
   boxe(07,13,13,65)
   rodape("Aguarde, indexando arquivos...")
   ///////////////////////////
   use pcforn01
   if ! eof()
      index on cgcfor to pcforni1 eval progresso("Arquivo de Fornecedores","Indexado por CGC              ") &&& Por CGC do Fornecedor
      inkey(1)
      @ 08,14 clear to 12,64
      index on razfor to pcforni2 eval progresso("Arquivo de Fornecedores","Indexado por Razao Social     ") &&& Por Razao Social do Forncedor
      inkey(1)
   endif
   ///////////////////////////
   close all
   use pcprod01
   if ! eof()
      @ 08,14 clear to 12,64
      index on codpro to pcprodi1 eval progresso("Arquivo de Produtos    ","Indexado por Codigo PLU       ") &&& Por codigo do produto
      inkey(1)
      @ 08,14 clear to 12,64
      index on despro to pcprodi2 eval progresso("Arquivo de Produtos    ","Indexado por Descri‡ao        ") &&& Por descricao do produto
      inkey(1)
      @ 08,14 clear to 12,64
      index on cgcfor to pcprodi3 eval progresso("Arquivo de Produtos    ","Indexado por CGC do Fornecedor") &&& Por Fornecedor do produto
      inkey(1)
   endif
   ///////////////////////////
   close all
   use pcclie01
   if ! eof()
      @ 08,14 clear to 12,64
      index on codcli to pccliei1 eval progresso("Arquivo de Clientes    ","Indexado por Codigo           ") &&& Por codigo do Cliente
      inkey(1)
      @ 08,14 clear to 12,64
      index on nomcli to pccliei2 eval progresso("Arquivo de Clientes    ","Indexado por Nome             ") &&& Por nome do cliente
      inkey(1)
      @ 08,14 clear to 12,64
      index on cgccli to pccliei3 eval progresso("Arquivo de Clientes    ","Indexado por RG               ") &&& Por RG do cliente
      inkey(1)
   endif
   ///////////////////////////
   close all
   use pccrec01
   if ! eof()
      index on num_nfsc to pccreci1 eval progresso("Arq.Contas a Receber   ","Indexado por Nota Fiscal      ")
      inkey(1)
      @ 08,14 clear to 12,64
      index on dta_venc to pccreci2 eval progresso("Arq.Contas a Receber   ","Indexado por Data Vencimento  ") 
      inkey(1)
      @ 08,14 clear to 12,64
      index on cod_clie to pccreci3 eval progresso("Arq.Contas a Receber   ","Indexado por Codigo do Cliente") 
      inkey(1)
   endif
   ///////////////////////////
   close all
   use pccpag01
   if ! eof()
      @ 08,14 clear to 12,64
      index on num_nfsc to pccpagi1 eval progresso("Arq.Contas a Pagar     ","Indexado por Nota Fiscal      ") 
      inkey(1)
      @ 08,14 clear to 12,64
      index on dta_venc to pccpagi2 eval progresso("Arq.Contas a Pagar     ","Indexado por Data Vencimento  ") 
      inkey(1)
      @ 08,14 clear to 12,64
      index on cgc_forn to pccpagi3 eval progresso("Arq.Contas a Pagar     ","Indexado por CGC do Fornecedor") 
      inkey(1)
   endif
   ///////////////////////////
   close all
   use pccaixa1
   if ! eof()
      @ 08,14 clear to 12,64
      index on num_nfsc to pccaixi1 eval progresso("Arq.Contas Recebidas   ","Indexado por Nota Fiscal      ") 
      inkey(1)
      @ 08,14 clear to 12,64
      index on dta_pagt to pccaixi2 eval progresso("Arq.Contas Recebidas   ","Indexado por Data Pagamento   ") 
      inkey(1)
      @ 08,14 clear to 12,64
      index on cod_clie to pccaixi3 eval progresso("Arq.Contas Recebidas   ","Indexado por Codigo do Cliente") 
      inkey(1)
   endif
   ///////////////////////////
   close all
   use pcpgefe1
   if ! eof()
      @ 08,14 clear to 12,64
      index on num_nfsc to pcpgefi1 eval progresso("Arq.Contas Pagas       ","Indexado por Nota Fiscal      ") 
      inkey(1)
      @ 08,14 clear to 12,64
      index on dta_pagt to pcpgefi2 eval progresso("Arq.Contas Pagas       ","Indexado por Data Pagamento   ") 
      inkey(1)
      @ 08,14 clear to 12,64
      index on cgc_forn to pcpgefi3 eval progresso("Arq.Contas Pagas       ","Indexado por CGC do Fornecedor") 
      inkey(1)
   endif
   aviso("Indexa‡ao efetuada com sucesso!.")
   close all
elseif opmanu=2
   cabecalho(" Manuten‡ao do Sistema - Limpeza de Arquivos")
   confirma(" Deseja efetuar limpeza dos arquivos? <S/N> ")
   if wconf="N"
      return
   endif
   boxe(07,13,13,65)
   rodape("Aguarde, efetuando limpeza nos arquivos...")
   setcolor(cor)
   ///////////////////////////
   limpeza("Fornecedores","pcforn01")
   limpeza("Produtos","pcprod01")
   limpeza("Clientes","pcclie01")
   limpeza("Contas a Receber","pccrec01")
   limpeza("Contas a Pagar","pccpag01")
   limpeza("Contas Recebidas","pccaixa1")
   limpeza("Contas Pagas","pcpgefe1")
   aviso("Limpeza de arquivos efetuada com sucesso!.")
endif
close all
return

function progresso(arq,ind)
local completo := recno()/lastrec() * 100
corvelha=setcolor()
setcolor("b/bg")
arq=alltrim(arq)
ind=alltrim(ind)
central(08,arq)
central(10,ind)
porc=transform(completo,"999 %")
var1=" de "
var2=alltrim(str(reccount()))
var3=" registros."
porcentagem=porc += var1 += var2 += var3
central(12,porcentagem)
setcolor(corvelha)
return .t.

function limpeza(arq,nom)
use (nom)
corvelha=setcolor()
setcolor("b/bg")
@ 08,14 clear to 12,64
central(08,"Arquivo de "+arq)
central(12,"verificando...")
central(10,"Antes da Limpeza..:"+ alltrim(str(reccount())))
pack
central(12,"Apos a Limpeza....:"+ alltrim(str(reccount())))
setcolor(corvelha)
close database
inkey(1)
return .t.


