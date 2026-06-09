if opensa = 1
   entrada()
   return
elseif opensa = 2
   devolucao()
   return
endif

save screen to wtela_venda
set dele on
select 1
use pcprod01 index pcprodi1,pcprodi2                     //produtos
if reccount()=0
   aviso("ATENCAO! Impossivel realizar vendas, n∆o h† produtos cadastrados !")
   close data
   return
endif
select 2
use pctempvd                                    //temporario(browse)
select 3
use pccrec01 index pccreci1                     //vendas
select 4
use pcclie01 index pccliei1,pccliei2,pccliei3   //clientes
if reccount()=0
   aviso("ATENCAO! Impossivel realizar vendas, n∆o h† clientes cadastrados !")
   close data
   return
endif
select 5
use pcnfsc                                      //notas fiscais
select 6
use pciteven
edita = ' '
setcolor(cor)
boxe(07,00,21,79)
save screen to wt_venda
saida01="S"
SAIDA="N"
wtotal = 0
do while .t.
   cabecalho(" Vendas de Mercadorias ")
   select 2
   if reccount()==0
      rodape("ESC-Fim",2)
   else
      rodape("ESC-Fim F10-Altera Itens",2)
   endif
   select 1
   store 0 to wcodpro,wqtvend
   setcolor(cor)
   setcursor(1)
   set key -9 to bitens
   set key 287 to prods
   volta=" "
   @ 08,01 clear to 09,78
   @ 08,02 say "Codigo do Produto.:" get wcodpro pict "99999-9" valid(! empty(wcodpro))
   read
   if saida="S"
      exit
   endif
   if lastkey()==27
      if saida01 <> "N"  
          exit
      endif  
   endif
   saida01="S"     
   volta="S"
   seek wcodpro
   if ! eof()
      set key 287 to
      if preven = 0 .or. estpro = 0
         aviso("Produto sem estoque ou com preáo zerado")
         loop
      endif
      if pcprod01->tipest="MATERIA-PRIMA"
         aviso("Selecione um produto MANUFATURADO")
         loop
      endif
      wdespro = pcprod01 -> despro
      westpro = pcprod01 -> estpro
      wpreven = pcprod01 -> preven
      @ 08,31 say "Descriáao.....:"
      @ 09,02 say "Quant.Estoque.....:"
      @ 09,31 say "Preáo de Venda:"
      setcolor("gr+/b")
      @ 08,47 say wdespro pict "@!"
      @ 09,21 say westpro pict "9999.999"
      @ 09,47 say wpreven pict "@E 99,999.99"
      setcolor(cor)
      @ 09,58 say "Qt.Venda.:" get wqtvend pict "9999.999" valid(qtvenda(.t.))
      read
      clear gets
      if lastkey()==27
         exit
      endif
      select 2
      if reccount() < 30
         append blank
         pctempvd -> codpro = wcodpro
         pctempvd -> despro = wdespro
         pctempvd -> preven = wpreven
         pctempvd -> quantv = wqtvend
         pctempvd -> totpro = (wpreven * wqtvend)
         commit
         itens()
      else
         aviso("A quantidade maxima de itens do pedido foi preenchida.")
      endif
      loop
   else
      if volta # "S"
         aviso("Produto nao cadastrado.")
      endif
   endif
enddo
select 2
zap
close all
return



proc bitens
select 2
if reccount()#0
   clear gets
   set key -9 to
   edita = "S"
   select 2
   itens()
   edita = ' '
endif
select 1
return


func itens
rodape("F4-Cancela Item / F5-Mais Produtos-Fim / F6-Confirma Venda ",2)
corvelha=setcolor()
setcolor(cor)
declare V1[5],V2[5],V3[5]
V1[1]="CODPRO"
V1[2]="DESPRO"
V1[3]="PREVEN"
V1[4]="quantv"
V1[5]="TOTPRO"
V2[1]="@R 99999-9"
V2[2]="@!"                
V2[3]="@E 99,999.99"   
V2[4]="9999.999"
V2[5]="@E 99,999.99"
V3[1]="Codigo PLU"
V3[2]="Descriáao"         
v3[3]="    Preáo"   
V3[4]="Quantidade"
V3[5]="    Total"
@ 10,00 to 21,79
@ 10,00 say chr(195)
@ 10,79 say chr(180)
clear gets
dbedit(11,02,20,77,v1,"pcitens",v2,v3," "," ",.T.)
FUNCTION pcitens
PARAMETERS MODO
IF SAIDA="S"
   *close data
   return(0)
ENDIF
if edita # "S"
   setcolor(corvelha)
   return(0)
endif
IF MODO=4
   IF LASTKEY()==-4
      volta="S"
      edita = ' '
      setcolor(corvelha)
      return(0)
   elseif lastkey()==-3
      delete
      pack
   elseif lastkey()==-5
      sum totpro to wtotal
      if wtotal # 0
         *telacli=savescreen(7,0,24,79)
         setcolor(corvelha)
         edita = ' '
         select 2
         go top
         conf1={"Sim","Cancelar"}
         conf2=alert("Confirma Venda?",conf1)
         if conf2 = 1
            rodape("Aguarde, baixando o estoque pela quantidade vendida...",2)
            select 2
            go top
            wquant = 0
            west = 0
            do while .t.
               select 2
               wquant = quantv
               codige = codpro
               select 1
               seek codige
               west = estpro - wquant
               pcprod01->estpro = west
               select 2
               skip
               if eof()
                  exit
               endif
            enddo
            clear gets
            *tela(3,9,20)
            boxe(07,00,21,79)
            cabecalho(" Contas a Receber - Inclusao ")
            set softseek off
            ordemind=dbsetorder()
            wcod_clie = 0
            Do while .t.  
               select 3
               wnum_parc = 1
               store 0 to wnum_nfsc,wnum_dupl  &&&,wval_nfsc,wval_parc //alteracao Fabio
               wval_nfsc = wtotal
               wval_parc = wtotal
               wdta_emis = date()
               wdta_venc = date()
               wtip_said = space(1)
               wobs_nfsc = space(20)
               wfor_paga = space(10)
               setcursor(1)
               rodape("Alt+S-Seleciona Cliente ESC-Fim",2)
               select 4
               set order to 1
               set key 287 to sel_clie
               @ 09,04 say "Cliente.............:" get wcod_clie pict "99999-9" valid (! empty(wcod_clie)) 
               read
               set key 287 to
               seek wcod_clie
               if ! eof()
                  old_cor=setcolor()
                  @ 09,36 say "Nome:"
                  setcolor("gr+/b")
                  @ 09,42 say pcclie01 -> nomcli pict "@!S38"
                  setcolor(old_cor)
                  do while .t.
                     *********** rotina para saber Nß da NF
                     select 5
                     wnum_nfsc=nfsc+1
                     *********** rotina para saber Nß da NF
                     @ 10,04 say "Nß Nota  Fiscal.....:"
                     set color to gr+/b
                     @ 10,26 say wnum_nfsc 
                     select 3
                     set filter to cod_clie = wcod_clie
                        do while .t.
                           setcolor(cor)
                           @ 11,04 say "Parcela.............:" 
                           setcolor("gr+/b")
                           @ 11,26 say wnum_parc pict "9" 
                           setcolor(cor)
                           @ 12,04 say "Data da Emissao.....:" get wdta_emis 
                           @ 13,04 say "Data do Vencimento..:" get wdta_venc 
                           @ 14,04 say "Valor da Nota Fiscal:" get wval_nfsc pict "@E 99,999.99" valid (! empty(wval_nfsc)) //alteracao Fabio
                           @ 15,04 say "Valor da Parcela....:" get wval_parc pict "@E 99,999.99" valid (valor(.t.))         //alteracao Fabio
                           @ 16,04 say "Nß Duplicata........:" get wnum_dupl pict "9999999"                                 //alteracao Fabio
                           @ 17,04 say "Venda/Bonif/Troca...:" get wtip_said pict "!" valid (wtip_said $ "VBT")             //alteracao Fabio
                           @ 18,04 say "Forma de Pagamento..:" get wfor_paga pict "@!"
                           @ 19,04 say "Observaáoes.........:" get wobs_nfsc pict "@!"                                      //alteracao Fabio
                           read
                           wval_nota = wval_nfsc
                           if wnum_parc = 1
                              wvalor = wval_nfsc
                           endif
                           confirma("Confirma Inclusao? <S/N>")
                           if wconf = "S"
                              aguarde(" Aguarde, organizando arquivos... ")
                              append blank
                              pccrec01 -> cod_clie = wcod_clie
                              pccrec01 -> num_nfsc = wnum_nfsc
                              pccrec01 -> num_parc = wnum_parc
                              pccrec01 -> dta_emis = wdta_emis
                              pccrec01 -> dta_venc = wdta_venc
                              pccrec01 -> val_nfsc = wvalor
                              pccrec01 -> val_parc = wval_parc
                              pccrec01 -> num_dupl = wnum_dupl
                              pccrec01 -> tip_said = wtip_said
                              pccrec01 -> for_paga = wfor_paga   
                              pccrec01 -> obs_nfsc = wobs_nfsc
                              commit
                              wnum_parc = wnum_parc + 1
                              wval_nfsc = wval_nfsc - wval_parc
                              wval_parc = 0
                              select 5
                              replace nfsc with wnum_nfsc
                              select 2
                              go top
                              do while .t.
                                 wcodpro = codpro
                                 wquanti = quantv
                                 select 6
                                 append blank
                                 pciteven->num_nfsc = wnum_nfsc
                                 pciteven->cod_prod = wcodpro
                                 pciteven->qtd_prod = wquanti
                                 pciteven->cod_clie = wcod_clie
                                 pciteven->val_nfsc = wval_nota
                                 pciteven->dta_vend = date()
                                 commit
                                 select 2
                                 skip
                                 if eof()
                                    exit
                                 endif
                              enddo
                              select 2
                              zap
                           endif
                           if wval_nfsc = 0
                              exit
                           endif
                           rodape("ESC-Fim",2)
                        enddo
                        wcgc_forn = space(14)
                        exit
                     set filter to
                  enddo
               else
                  aviso(" Cliente nao Cadastrado ")
                  loop
               endif
               saida="S"
               exit
            enddo
            ***************
            * Impr.Pedido *
            ***************
            form_tela()
            wtotal=0
            do while .t.
               confirma("Confirma impress∆o do pedido? <S/N>")
               if wconf = "S"
                  if ! isprinter()
                     aviso("Impressora nao Disponivel")
                  else
                     rodape("Aguarde, emitindo pedido...")                    
                     set devi to printer
                     *set printer on
                     *set print to teste
                     wnum_ped = wnum_nfsc
                     @ 00,00 say "+" + repl("-",78) + "+"
                     @ 01,00 say "| Nome da Empresa Ltda - CGC da Empresa - Ins.Estadual da Empresa              |" 
                     @ 02,00 say "| Endereco da Empresa                                                          |"   
                     @ 03,00 say "| Pedido N." + str(wnum_ped) + space(15) + "Data da Emissao:" + dtoc(date()) + space(18) + "|"
                     @ 04,00 say "+" + repl("-",78) + "+"
                     select 4
                     seek wcod_clie
                     @ 05,00 say "| Cliente.:"
                     @ 05,12 say pcclie01-> cgccli pict "@R 99.999.999/9999-99"
                     @ 05,34 say pcclie01-> nomcli pict "@!"
                     @ 05,79 say "|"
                     @ 06,00 say "| Endereco:"
                     @ 06,12 say pcclie01-> endcli pict "@!"
                     @ 06,46 say pcclie01-> muncli pict "@!"
                     @ 06,68 say pcclie01-> estcli pict "@!"
                     @ 06,79 say "|"
                     @ 07,00 say "| CEP: "  + pcclie01-> cepcli
                     @ 07,18 say "Bairro: " + pcclie01-> baicli  
                     @ 07,48 say "Fone: "   + str(pcclie01-> foncli)
                     @ 07,79 say "|"
                     @ 08,00 say "| Inscr.Estadual: " + pcclie01-> inscli
                     @ 08,79 say "|"
                     @ 09,00 say "+" + repl("-",78) + "+"                                                        
                     @ 10,00 say "| Operacao: "
                     if wtip_said = "B"
                        wtipo="BONIFICACAO"
                     elseif wtip_said = "V"
                        wtipo="VENDA"
                     else
                        wtipo="TROCA"
                     endif
                     @ 10,12 say wtipo
                     @ 10,25 say "Forma de Pagamento: "
                     @ 10,45 say wfor_paga
                     @ 10,55 say "Vencimento: "  
                     @ 10,68 say date()
                     @ 10,79 say "|"
                     @ 11,00 say "+" + repl("-",78) + "+"
                     @ 12,00 say "| Produto                                  Quantidade  Valor Unit. Valor Total |"
                     @ 13,00 say "+" + repl("-",78) + "+"
                     wlin=14
                     select 6
                     wnum_nf = pciteven->num_nfsc
                     go top
                     do while wlin < 34 .and. ! eof()
                        if pciteven->num_nfsc = wnum_nf
                           @ wlin,00 say "|"
                           @ wlin,02 say pciteven-> cod_prod pict "99999-9"
                           wcod = pciteven-> cod_prod
                           select 1
                           seek wcod
                           @ wlin,10 say pcprod01-> despro pict "@!S35"
                           wpreco = pcprod01 -> preven
                           select 6
                           @ wlin,44 say pciteven-> qtd_prod pict "9999.999"
                           @ wlin,56 say wpreco pict "@E 999.99"  
                           @ wlin,66 say wpreco * pciteven-> qtd_prod pict "@E 99,999.99"  
                           @ wlin,79 say "|"
                           wtotal = pciteven-> val_nfsc
                           wlin = wlin+1
                        endif
                        skip
                     enddo
                     @ wlin,00 say "+" + repl("-",78) + "+"
                     @ 55,00 say "+" + repl("-",78) + "+"
                     @ 56,00 say "|"
                     @ 56,46 say "Total dos Produtos:"
                     select 6
                     @ 56,65 say wtotal pict "@E 999,999.99"
                     wtotal=0
                     @ 56,79 say "|"
                     @ 57,00 say "+" + repl("-",78) + "+"
                     set devi to screen
                     *set printer off
                     *set printer to
                     eject
                     exit
                  endif
               else
                  exit
               endif
            enddo
            ***************
            * Fim Impress *
            ***************
            selecao = ' '
            select 2
            dbsetorder(ordemind)
            set softseek on
            setcursor(1)
            restore screen from wt_venda
            restore screen from wtela_venda
            return(2)
         endif
      endif
   endif
   return 2
endif
return 1

func qtvenda
if wqtvend > westpro .or. empty(wqtvend)
   return .f.
else
   return .t.
endif


func valor
if wval_parc > wval_nfsc .or. empty(wval_parc)
   return .f.
else
   return .t.
endif
return 1


proc sel_clie
save screen to tela_orig
clear gets
set key 287 to
selecao = "C"
do pccliebr
restore screen from tela_orig
return


***************************
***************************
proc entrada
public cgc
EDITA = " "
select 1
use pcprod01 index pcprodi1,pcprodi2
select 2
use pcforn01 index pcforni1,pcforni2
select 3
use pccpag01 index pccpagi1
select 4
use pctmpent
index on codpro to pcentind
use pctmpent index pcentind
select 5
use pciteent
boxe(07,00,21,79)
cabecalho(" Entrada de Mercadorias ")
do while .t. .and. lastkey() # 27
   select 4
   if reccount()==0
      rodape("ESC-Fim",2)
   else
      rodape("ESC-Fim  ALT+S-Seleciona Produto  F10-Altera Itens",2)
   endif
   set cursor on
   fim_nota = " "
   setcolor(cor)
   @ 10,01 to 10,78
   @ 10,00 say chr(195)
   @ 10,79 say chr(180)
   set key 287 to sel_for
   rodape("Alt+S-Seleciona Fornecedor / ESC-Fim",2)
   wcgc_forn= space(14)
   save screen to tela01
   @ 11,22 say "       "
   @ 08,01 say "C.G.C. do Fornecedor:" get wcgc_forn pict "@R 99.999.999/9999-99" valid (! empty(wcgc_forn))
   read
   if lastkey() = 27
      exit
   endif
   select 2
   seek wcgc_forn
   if eof()
      aviso("Fornecedor nao cadastrado")
   else
      rodape("ESC-Fim",2)
      setcolor("gr+/b")
      seek wcgc_forn
      @ 08,42 say pcforn01->razfor pict "@!S34"
      setcolor(cor)
      do while .t.
         wntfisc=0
         @ 09,01 say "Nß Nota Fiscal......:" get wntfisc pict "9999999" valid (!empty(wntfisc))
         read
         if lastkey()==27
            exit
         endif
         forn = wcgc_forn
         select 3
         set softseek off
         set filter to cgc_forn = forn
         seek wntfisc
         if ! eof()
            aviso("Nota fiscal ja cadastrada")
            loop
         else
            wvalnf = 0
            @ 09,42 say "Valor Liquido..:" get wvalnf pict "@E 99,999.99" valid (! empty(wvalnf))
            read
            wval_nfsc = wvalnf
            do while lastkey() # 27
               volta = " "
               rodape("ESC-Fim / ALT+S-Seleciona Produto / F10-Altera Itens",2)
               @ 11,01 clear to 12,78
               set key 287 to selpro
               set key -9 to alte_itens
               wcodpro = 0
               @ 11,01 say "Codigo do Produto...:" get wcodpro pict "9999-9" valid (! empty(wcodpro))
               read
               if lastkey()==27
                  exit
               endif
               select 1
               seek wcodpro
               if fim_nota = "S"
                  exit
               endif
               if eof()
                  if volta # "S"
                     aviso("Produto nao cadastrado")
                  endif
               else
                  select 4
                  seek wcodpro
                  if ! eof()
                     aviso("Produto repetido. Se voce quiser alterar a sua quantidade, voce tera de exclui-lo e depois readiciona-lo com a quantidade correta.")
                     loop
                  endif
                  select 2
                  set key 287 to
                  cor01 = setcolor()
                  setcolor("gr+/b")
                  wdespro = pcprod01->despro
                  @ 11,42 say pcprod01->despro
                  setcolor(cor)
                  wqtentr = 0
                  wvlentr = 0
                  @ 12,01 say "Quant.Entrada.......:" get wqtentr pict "9999.999" valid (! empty(wqtentr))
                  @ 12,42 say "Valor Entrada.......:" get wvlentr pict "@E 99,999.99" valid (! empty(wvlentr))
                  read
                  if lastkey()==27
                     exit
                  endif
                  select 4
                  append blank
                  pctmpent -> codpro = wcodpro
                  pctmpent -> despro = wdespro
                  pctmpent -> preent = wvlentr
                  pctmpent -> qtentr = wqtentr
                  pctmpent -> totpro = wvlentr * wqtentr
                  commit
                  brow()
               endif
            enddo
         endif
         exit
      enddo
      set filter to
   endif
enddo
set key 287 to
selecao = " "
select 4
zap
close all
return

proc sel_for
save screen to tela_orig
clear gets
set key 287 to
selecao = "C"
do pcfornbr
set softseek off
dbsetorder(1)
restore screen from tela_orig
return

proc selpro
save screen to tela_orig
clear gets
set key 287 to
selecao = "S"
cgc=wcgc_forn
do pcprodbr
set softseek off
dbsetorder(1)
restore screen from tela_orig
return

proc alte_itens
select 4
if codpro > 0
   clear gets
   set key -9 to
   edita = "S"
   select 4
   brow()
   volta = "S"
   edita = ' '
endif
select 1
return

if codpro = 0
   edita = " "
else
   edita = "S"
endif
brow()
return


proc brow
set key -9 to
rodape("F4-Cancela Item F5-Mais /Fim F6-Confirma Entrada",2)
corvelha=setcolor()
setcolor(cor)
select 4
sum totpro to wtotal
count to nitens 
declare V1[5],V2[5],V3[5]
V1[1]="CODPRO"
V1[2]="DESPRO"
V1[3]="PREENT"
V1[4]="QTENTR"
V1[5]="TOTPRO"
V2[1]="@R 99999-9"
V2[2]="@!"                
V2[3]="@E 99,999.99"   
V2[4]="9999.999"
V2[5]="@E 99,999.99"   
V3[1]="Codigo PLU"
V3[2]="Descriáao"         
v3[3]="     Preáo"   
V3[4]="   Quant."
V3[5]="    Total"
@ 13,00 to 21,79
@ 13,00 say chr(195)
@ 13,79 say chr(180)                     
dbedit(14,01,20,78,v1,"ENTRITENS",v2,v3,"ƒ"," ",.T.)
FUNCTION ENTRITENS
PARAMETERS MODO
if edita # "S"
   setcolor(corvelha)
   return(0)
endif
IF MODO=4            
   IF LASTKEY()==-4
      set key -9 to alte_itens
      edita = ' '
      setcolor(corvelha)
      return(0)
   elseif lastkey()==-3
      delete
   elseif lastkey()==-5
      sum totpro to wtotal
      if wtotal # 0
         if wtotal # wvalnf
            aviso("Soma dos itens nao bate com o total da nota")
         else
            rodape("Aguarde, atualizando quantidade do estoque...",2)
            select 4
            go top
            wquant = 0
            west = 0
            do while .t.
               select 4
               wquant = qtentr 
               codige = codpro
               select 1
               seek codige
               west = estpro + wquant
               pcprod01->estpro = west
               select 4
               skip
               if eof()
                  exit
               endif
            enddo
****---->>>>            save screen to tela01
            clear gets
            boxe(07,00,21,79)
            setcursor(1)
            cabecalho(" Contas a Pagar - Inclusao ")
            set escape off
            Do while wval_nfsc > 0
               select 3
               wnum_parc = 1
               wval_parc = wval_nfsc
               wnum_nfsc = wntfisc
               wnum_dupl = 0
               wdta_entr = date()
               wdta_venc = date()
               wtip_entr = space(1)
               wobs_nfsc = space(20)
               @ 09,04 say "Fornecedor..........:"
               @ 10,04 say "Nß Nota  Fiscal.....:" 
               setcolor("gr+/b")
               @ 09,26 say  wcgc_forn pict "@R 99.999.999/9999-99"
               @ 09,45 say pcforn01 -> razfor pict "@!S34"
               @ 10,26 say wnum_nfsc pict "9999999" 
               do while .t.
                  rodape("Confirme o valor da nota",2)
                  select 3
                  setcolor(cor)
                  @ 11,04 say "Parcela.............:"
                  setcolor("gr+/b")
                  @ 11,26 say wnum_parc pict "99"
                  setcolor(cor)
                  @ 12,04 say "Data da Emissao.....:" get wdta_entr
                  @ 13,04 say "Data do Vencimento..:" get wdta_venc
                  @ 14,04 say "Valor da Nota Fiscal:"
                  setcolor("gr+/b")
                  @ 14,26 say wval_nfsc pict "@E 99,999.99"
                  setcolor(cor)
                  @ 15,04 say "Valor da Parcela....:" get wval_parc pict "@E 99,999.99" valid (valor(.t.))
                  @ 16,04 say "Nß Duplicata........:" get wnum_dupl pict "9999999"
                  @ 17,04 say "Compra/Bonif/Despesa:" get wtip_entr pict "!" valid (wtip_entr $ "CBD")
                  @ 18,04 say "Observaáoes.........:" get wobs_nfsc pict "@!"
                  read
                  wval_nota = wval_nfsc
                  if wnum_parc = 1
                     wvalor = wval_nfsc
                  endif
                  confirma("Confirma Inclusao? <S/N>")
                  if wconf = "S"
                     aguarde(" Aguarde, organizando arquivos... ")
                     append blank
                     pccpag01 -> cgc_forn = wcgc_forn
                     pccpag01 -> num_nfsc = wnum_nfsc
                     pccpag01 -> num_parc = wnum_parc
                     pccpag01 -> dta_entr = wdta_entr
                     pccpag01 -> dta_venc = wdta_venc
                     pccpag01 -> val_nfsc = wvalor
                     pccpag01 -> val_parc = wval_parc
                     pccpag01 -> num_dupl = wnum_dupl
                     pccpag01 -> tip_entr = wtip_entr
                     pccpag01 -> obs_nfsc = wobs_nfsc
                     commit 
                     wnum_parc = wnum_parc + 1
                     wval_nfsc = wval_nfsc - wval_parc
                     wval_parc = 0
                     if wval_nfsc = 0
                        exit
                     endif
                  endif
                  if wval_nfsc = 0
                     exit
                  endif
               enddo
               if wval_nfsc=0
                  exit
               endif
            enddo
            set escape on
            select 4
            go top
            do while .t.
               wcodpro = codpro
               wquanti = qtentr
               wprecoe = preent
               select 5
               append blank
               pciteent->num_nfsc = wnum_nfsc
               pciteent->cod_prod = wcodpro
               pciteent->qtd_prod = wquanti
               pciteent->pre_entr = wprecoe
               pciteent->cgc_forn = wcgc_forn
               pciteent->val_nfsc = wval_nota
               pciteent->dta_entr = date()
               commit
               select 4
               skip
               if eof()
                  exit
               endif
            enddo
            @ 11,01 clear to 20,78
            restore screen from tela01
            select 4
            zap
            edita = " "
            fim_nota = "S"
            clear gets
         endif
      endif
      return(0)  
   endif
   return 2
endif
return 1

proc devolucao
EDITA = " "
select 1
use pcprod01 index pcprodi1,pcprodi2
select 2
use pcclie01 index pccliei1,pccliei2,pccliei3
select 3
use pccrec01 index pccreci1
select 4
use pciteven index pciteve1
reindex
form_tela()
cabecalho(" Devolucao de Mercadorias ")
do while .t. .and. lastkey() # 27
   set cursor on
   fim_nota = " "
   boxe(07,00,14,79)
   setcolor(cor)
   set key 287 to sel_cli
   rodape("Alt+S-Seleciona Cliente  ESC-Fim",2)
   wcod_clie=0
   @ 09,01 say "Codigo do Cliente...:" get wcod_clie pict "99999-9" valid (! empty(wcod_clie))
   read
   if lastkey() = 27
      exit
   endif
   select 2
   seek wcod_clie
   if eof()
      aviso("Cliente nao cadastrado")
   else
      rodape("ESC-Fim",2)
      setcolor(cor)
      @ 09,33 say "Nome...:"
      setcolor("gr+/b")
      seek wcod_clie
      @ 09,42 say pcclie01->nomcli pict "@!S34"
      setcolor(cor)
      do while .t.
         wntfisc=0
         @ 10,01 say "Nß Nota Fiscal......:" get wntfisc pict "9999999" valid (!empty(wntfisc))
         read
         if lastkey()==27
            exit
         endif
         clie = wcod_clie
         select 3
         set softseek off
         set filter to cod_clie = clie
         seek wntfisc
         if eof()
            aviso("Nota fiscal nao cadastrada")
            loop
         else
            wvalnf = 0
            @ 10,42 say "Valor Liquido..:"
            @ 11,01 to 11,78
            @ 11,00 say chr(195)
            @ 11,79 say chr(180)
            @ 12,01 say "Data do Lancamento: " 
            @ 12,33 say "Data do Vencimento: "
            @ 13,01 say "Tipo de Operacao..: "
            @ 13,33 say "Duplicata Numero..: "    
            velha=setcolor()
            setcolor("gr+/b")
            @ 10,58 say val_nfsc pict "@E 99,999.99"
            @ 12,21 say pccrec01-> dta_emis
            @ 12,53 say pccrec01-> dta_venc
            if pccrec01-> tip_said = "V"
                wtipo = "VENDA      "
            elseif pccrec01-> tip_said = "B"
                wtipo = "BONIFICACAO"
            else
                wtipo = "TROCA      "                                
            endif    
            @ 13,21 say wtipo
            @ 13,53 say pccrec01-> num_dupl
            setcolor(velha)
            confirma("Deseja devolver os itens desta nota no estoque? <S/N>")
            if wconf = "S"
               rodape("Aguarde, organizando arquivos...",2)
               select 4
               seek wntfisc
               set filter to num_nfsc = wntfisc
               do while .t.
                  select 4
                  wcodpro = cod_prod
                  wquanti = qtd_prod
                  select 1
                  seek wcodpro
                  west = estpro + wquanti
                  replace estpro with west
                  commit
                  select 4
                  delete
                  skip
                  if eof()
                     exit
                  endif
               enddo
               pack
               set filter to
               select 3
               seek wntfisc
               set filter to num_nfsc = wntfisc
               do while .t.
                  delete
                  skip
                  if eof()
                     exit
                  endif
               enddo
               pack
               set filter to
               close all
               return
            endif
         endif
         exit
      enddo
   endif
enddo
set key 287 to
close all
return


proc sel_cli
save screen to tela_orig
set key 287 to
clear gets
selecao = "S"
do pccliebr
set softseek off
dbsetorder(1)
restore screen from tela_orig
return


proc prods
save screen to tela_orig
set key 287 to
clear gets
produtos()
set softseek off
dbsetorder(1)
set key 287 to prods
restore screen from tela_orig
return

proc produtos
save screen to tel_ven1
clear gets
boxe(05,26,22,78)
select 1
set softseek on
set filter to tipest="MANUFATURADO"
rodape("ENTER-Seleciona - ESC-Fim  F2-Codigo  F3-Descricao")
declare V1[9],V2[9],V3[9]
V1[1]="CODPRO"
V1[2]="DESPRO"
V1[3]="EMBFEC"
V1[4]="QUAFEC"
V1[5]="EMBUNI"
V1[6]="QUAUNI"
V1[7]="UNDMED"
v1[8]="PREVEN"
v1[9]="ESTPRO"
V2[1]="@R 99999-9"
V2[2]="@!"                
V2[3]="@!"                
V2[4]="9999"
V2[5]="@!"
V2[6]="9999"
V2[7]="@!"
V2[8]="@E 9,999.99"
V2[9]="9999.999"
V3[1]="Codigo PLU"
V3[2]="Descriáao"         
V3[3]="Emb.Fechada"       
V3[4]="Quant.Emb.Fech."
V3[5]="Emb.Unit†ria"
V3[6]="Quant.Emb.Unit."
V3[7]="Unid.Medida"
V3[8]="Preáo de Venda"
V3[9]="Estoq.Atual"
dbedit(06,27,21,77,v1,"pcprods",v2,v3,.T.)
FUNCTION pcprods
PARAMETERS MODO
save screen to tela01
if modo = 4
   if lastkey()==27
      volta="S"  
      saida01 = "N"
      set order to 1
      set softseek off
      set filter to
      return(0)
   elseif lastkey()==13
      if recc() # 0
         wcodpro = pcprod01->codpro
         set order to 1
         set softseek off
         set filter to
         return(0)
      endif
   elseif lastkey()==-1
      buscprocod()
   elseif lastkey()==-2
      buscprodes()
  endif
  rest screen from tela01 
endif
return 1


