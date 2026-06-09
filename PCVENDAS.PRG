setcursor(1)
private wtotal:=0
private v_codpro[30 + 1]
private v_qtvend[30 + 1]
private v_preven[30 + 1]
private v_despro[30 + 1]
private v_totpro[30 + 1]
afill(v_codpro, 0)
afill(v_preven, 0)
afill(v_qtvend, 0)
afill(v_despro, space(30))
afill(v_totpro, 0)
public g_ind
g_ind:= 1
m_lin:= 10
v_cod=0
volta="N"
select 1
use pcprod01 index pcprodi1,pcprodi2                     //produtos
if reccount()=0
   aviso("ATENCAO! Impossivel realizar vendas, n∆o h† produtos cadastrados !")
   close data
   return
endif
select 2
use pciteven
select 3
use pccrec01 index pccreci1                     //vendas
select 4
use pcclie01 index pccliei1,pccliei2,pccliei3   //clientes
select 5
use pcnfsc                                      //notas fiscais
select 1
boxe(07,00,21,79)
@ 08,01 say "Codigo"
@ 08,10 say "Descricao"
@ 08,42 say "Quantidade"
@ 08,58 say "Preco"
@ 08,70 say "Total"
@ 09,00 say chr(195)+repl(chr(196),78)+chr(180)
@ 19,00 say chr(195)+repl(chr(196),78)+chr(180)
do while (.T.)
   cabecalho(" Saida de Mercadorias ")
   rodape("ESC-Fim  F2-Confirma Pedido  F3-Tira Produto  F4-Seleciona Produto  Use "+chr(24)+" "+chr(25)+"")
   set softseek off
   if volta="S"
      volta="N"
      afill(v_codpro, 0)
      afill(v_preven, 0)
      afill(v_qtvend, 0)
      afill(v_despro, space(30))
      afill(v_totpro, 0)
      setcolor(cor)
      m_lin=10
      g_ind=1
      @ 10,01 clear to 18,78
      @ 20,01 say space(77)
   endif
   @ m_lin,  1 get v_codpro[g_ind] picture "9999-9"
   set key -1 to p_clrgets
   set key -2 to p_clrgets
   set key -3 to p_clrgets
   set key 5  to p_clrgets
   read
   set key 5  to
   Set Key -1 to
   Set Key -2 to
   Set Key -3 to
   if LastKey() == 27
      close all
      return
   endif
   if lastkey() # 5 .and. lastkey() # -2 .and. lastkey() # -3 .and. lastkey() # -1
      if g_ind =30
         aviso("O numero maximo de itens do pedido foi satisfeito")
         loop
      endif
      if (ascan(v_codpro, v_codpro[g_ind], 1, g_ind - 1) > 0)
         aviso("Produto Repetido")
         loop
      else
         seek v_codpro[g_ind]
         if eof()
            aviso("Produto nao cadastrado")
            loop
         else
            if pcprod01-> estpro <= 0
               aviso("Produto sem estoque")
               loop
            endif
            setcolor("gr+/b")
            v_despro[g_ind]=pcprod01->despro
            v_preven[g_ind]=pcprod01->preven
            @ m_lin,10 say v_despro[g_ind]
            @ m_lin,58 say v_preven[g_ind] pict "@E 999.99"
            setcolor(cor)
            @ m_lin, 43 get v_qtvend[g_ind] picture "9999.999" valid (! empty(v_qtvend[g_ind]))
            read   
            if v_qtvend[g_ind] > pcprod01->estpro
               aviso("Quantidade insuficiente em estoque")
               loop
            endif
            v_totpro[g_ind]=v_qtvend[g_ind] * pcprod01->preven
            total("said")
            setcolor("gr+/b")
            @ m_lin, 68 say v_totpro[g_ind] pict "@E 999,999.99"
            setcolor(cor)
         endif
      endif
   endif
   if LastKey() == -3
      prods("1")
      v_codpro[g_ind]=v_cod
      loop
   endif
   if LastKey() == 5
      if g_ind > 1
         if Empty(v_codpro[g_ind])
           ********** alert("p_atug3000()")
         endif
         g_ind:= g_ind - 1
         if m_lin > 10
            m_lin:= m_lin - 2
         else
            Scroll(10, 1, 18, 78, -2)
            setcolor("gr+/b")
            seek v_codpro[g_ind]
            v_despro[g_ind]=pcprod01->despro
            v_preven[g_ind]=pcprod01->preven
            v_totpro[g_ind]=v_qtvend[g_ind] * pcprod01->preven
            @ m_lin,01 say v_codpro[g_ind] pict "9999-9"
            @ m_lin,10 say v_despro[g_ind]
            @ m_lin,43 say v_qtvend[g_ind] pict "9999.999"
            @ m_lin,58 say v_preven[g_ind] pict "@E 999.99"
            @ m_lin,68 say v_totpro[g_ind] pict "@E 999,999.99"
            setcolor(cor)
         endif
      endif
      loop
   elseif (LastKey() == -1)
      total("said")
      if wtotal > 0
         c_receber()
      else
         aviso("O valor da N.F. esta zerado.")
      endif
      loop
   elseif (LastKey() == -2)
      adel(v_codpro, g_ind)
      adel(v_qtvend, g_ind)
      v_codpro[31]:= 0
      v_qtvend[31]:= 0
      g_ind_bkp:= g_ind
      m_lin_bkp:= m_lin
      @ m_lin,01 clear to 18,78
      do while (m_lin <= 20 .AND. g_ind <= 30 .AND. !Empty(v_codpro[g_ind]))
         seek strzero(v_codpro[g_ind], 6)
         if (!EOF())
            setcolor("gr+/b")
            v_despro[g_ind]=pcprod01->despro
            v_preven[g_ind]=pcprod01->preven
            v_totpro[g_ind]=v_qtvend[g_ind] * pcprod01->preven
            @ m_lin,01 say v_codpro[g_ind] pict "9999-9"
            @ m_lin,10 say v_despro[g_ind]
            @ m_lin,43 say v_qtvend[g_ind] pict "9999.999"
            @ m_lin,58 say v_preven[g_ind] pict "@E 999.99"
            @ m_lin,68 say v_totpro[g_ind] pict "@E 999,999.99"
         endif
         m_lin:= m_lin + 2
         g_ind:= g_ind + 1
      enddo
      g_ind:= g_ind_bkp
      m_lin:= m_lin_bkp
      total("said")
      setcolor(cor)
      loop
   endif
   g_ind:= g_ind + 1
   if (g_ind > 30)
       g_ind:= 30
       loop
   endif
   m_lin:= m_lin + 2
   if (m_lin > 18)
       m_lin:= 18
       Scroll(10, 1, 18, 78, 2)
       setcolor("gr+/b")
       seek v_codpro[g_ind]
       v_despro[g_ind]=pcprod01->despro
       v_preven[g_ind]=pcprod01->preven
       v_totpro[g_ind]=v_qtvend[g_ind] * pcprod01->preven
       @ m_lin,01 say v_codpro[g_ind] pict "9999-9"
       @ m_lin,10 say v_despro[g_ind]
       @ m_lin,43 say v_qtvend[g_ind] pict "9999.999"
       @ m_lin,58 say v_preven[g_ind] pict "@E 999.99"
       @ m_lin,68 say v_totpro[g_ind] pict "@E 999,999.99"
       setcolor(cor)
   endif
enddo
release G_IND
close all
return


********************************
procedure P_CLRGETS

   clear gets
   return

********************************
function total(var)
wtotal:=0
for cont = 1 to 30
    codige = v_codpro[cont]
    select 1
    seek codige
    if ! eof()
       wtotal=v_qtvend[cont]*v_preven[cont]+wtotal  
    endif
next
if var="said"
   @ 20,01 say "Sub Total..:"
   setcolor("gr+/b")
   @ 20,14 say wtotal pict "@E 9,999,999.99"
   setcolor(cor)
elseif var="entr"
   return(wtotal)
endif
return

**********************************
proc c_receber
clear gets
wtotal=0
save screen to tela02
confirma("Confirma venda? <S/N>")
if wconf="S"
   set softseek off
   for cont = 1 to 30
       wquant = v_qtvend[cont]
       codige = v_codpro[cont]
       select 1
       if codige=0
          exit
       endif
       seek codige
       if ! eof()
          wtotal=v_qtvend[cont]*v_preven[cont]+wtotal  
       endif
   next
   if wtotal > 0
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
         rodape("Alt+S-Seleciona Cliente")
         select 4
         set order to 1
         set key 287 to sel_clie
         @ 09,04 say "Cliente.............:" get wcod_clie pict "99999-9" valid (! empty(wcod_clie)) 
         read
         if lastkey()==27
            loop
         endif
         set key 287 to
         set softseek off
         seek wcod_clie
         if ! eof()
            rodape("Confirme os dados da NF")
            old_cor=setcolor()
            @ 09,36 say "Nome:"
            setcolor("gr+/b")
            @ 09,42 say pcclie01 -> nomcli pict "@!S38"
            setcolor(old_cor)
            *********** rotina para saber Nß da NF
            select 5
            go bottom
            
            wnum_nfsc=pcnfsc->nfsc+1
            *********** rotina para saber Nß da NF
            do while .t.
               @ 10,04 say "Nß Nota  Fiscal.....:"
               set color to gr+/b
               @ 10,26 say wnum_nfsc 
               select 3
               set filter to cod_clie = wcod_clie
               do while .t.
                  rodape("Confirme os dados da NF")
                  setcolor(cor)
                  @ 11,04 say "Parcela.............:" 
                  @ 14,04 say "Valor da Nota Fiscal:"
                  setcolor("gr+/b")
                  @ 11,26 say wnum_parc pict "99" 
                  @ 14,26 say wval_nfsc pict "@E 9,999,999.99"
                  setcolor(cor)
                  @ 12,04 say "Data da Emissao.....:" get wdta_emis 
                  @ 13,04 say "Data do Vencimento..:" get wdta_venc 
*                 @ 14,04 say "Valor da Nota Fiscal:" get wval_nfsc pict "@E 9,999,999.99" valid (! empty(wval_nfsc)) //alteracao Fabio
                  @ 15,04 say "Valor da Parcela....:" get wval_parc pict "@E 9,999,999.99" valid (valor(.t.))         //alteracao Fabio
                  @ 16,04 say "Nß Duplicata........:" get wnum_dupl pict "9999999"                                 //alteracao Fabio
                  @ 17,04 say "Venda/Bonif/Troca...:" get wtip_said pict "!" valid (wtip_said $ "VBT")             //alteracao Fabio
                  @ 18,04 say "Forma de Pagamento..:" get wfor_paga pict "@!"
                  @ 19,04 say "Observaáoes.........:" get wobs_nfsc pict "@!"                                      //alteracao Fabio
                  read
                  if lastkey()==27
                     loop
                  endif
                  wval_nota = wval_nfsc
                  if wnum_parc = 1
                     wvalor = wval_nfsc
                  endif
                  confirma("Os dados estao corretos? <S/N>")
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
                     if wnum_parc = 1
                        select 5
                        append blank
                        pcnfsc->nfsc = wnum_nfsc
                        commit
                     endif
                     wnum_parc = wnum_parc + 1
                     wval_nfsc = wval_nfsc - wval_parc
                     wval_parc = 0
                     if wval_nfsc = 0
                        exit
                     endif
                     rodape("ESC-Fim")
                     wcgc_forn = space(14)
                     exit
                     set filter to
                  endif
               enddo
               if wval_nfsc = 0
                  exit
               endif
            enddo
         else
            aviso(" Cliente nao Cadastrado ")
            loop
         endif
         exit
      enddo
      rodape("Aguarde, baixando o estoque pela quantidade vendida...")
      wquant = 0
      west = 0
      for cont = 1 to 30
         wquant = v_qtvend[cont]
         codige = v_codpro[cont]
         select 1
         if codige=0
            exit
         endif
         seek codige
         if ! eof()
            west = estpro - wquant
            pcprod01->estpro = west
            select 2
            append blank
            pciteven->num_nfsc = wnum_nfsc
            pciteven->cod_prod = v_codpro[cont]
            pciteven->qtd_prod = v_qtvend[cont]
            pciteven->cod_clie = wcod_clie
            pciteven->val_nfsc = wtotal
            pciteven->dta_vend = date()
            commit
            west=0
         endif
      next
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
               setcursor(0)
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
               @ 05,00 say chr(15) + "| Cliente.:"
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
               @ 13,00 say "+" + repl("-",78) + "+" + chr(18)
               wlin=14
               select 2
               wnum_nf = pciteven->num_nfsc
               go top
               do while wlin < 44 .and. ! eof()
                  if pciteven->num_nfsc = wnum_nf
                     @ wlin,00 say "|"
                     @ wlin,02 say pciteven-> cod_prod pict "99999-9"
                     wcod = pciteven-> cod_prod
                     select 1
                     seek wcod
                     @ wlin,10 say pcprod01-> despro pict "@!S35"
                     wpreco = pcprod01 -> preven
                     select 2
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
               select 2
               @ 56,65 say wtotal pict "@E 999,999.99"
               wtotal=0
               @ 56,79 say "|"
               @ 57,00 say "+" + repl("-",78) + "+"
               eject
               set devi to screen
               setcursor(1)
               *set printer off
               *set printer to
               exit
            endif
         else
            exit
         endif
      enddo
      ***************
      * Fim Impress *
      ***************
      select 1
      set order to 1
      set softseek off
      setcursor(1)
   endif
   volta="S"
   rest screen from tela02
*else
*   alert("nao")
endif
return



function prods(var)
private cond
cond=var
save screen to tela03
boxe(05,28,21,79)
select 1
if var="1"
   set filter to tipest="MANUFATURADO"
endif
set softseek on
seek v_cod
if var="1"
   rodape("F2-Codigo F3-Descricao ENTER-Seleciona  Use "+chr(24)+" "+chr(25)+" ESC-Fim")
elseif var="2"
   rodape("Alt+A-Altera Custo F2-Codigo F3-Descricao ENTER-Seleciona  Use "+chr(24)+" "+chr(25)+" ESC-Fim")
endif
declare V1[16],V2[16],V3[16]
V1[1]="CODPRO"
V1[2]="DESPRO"
V1[3]="EMBFEC"
V1[4]="QUAFEC"
V1[5]="EMBUNI"
V1[6]="QUAUNI"
V1[7]="UNDMED"
V1[8]="CGCFOR"
V1[9]="PRECUS"
v1[10]="PREVEN"
v1[11]="ESTPRO"
v1[12]="ESTMAX"
v1[13]="ESTMIN"
v1[14]="TIPEST"
v1[15]="ICMPRO"
v1[16]="IPIPRO"
V2[1]="@R 99999-9"
V2[2]="@!"                
V2[3]="@!"                
V2[4]="9999"
V2[5]="@!"
V2[6]="9999"
V2[7]="@!"
V2[8]="@R 99.999.999/9999-99"
V2[9]="@E 9,999.99"
V2[10]="@E 9,999.99"
V2[11]="9999.999"
V2[12]="9999.999"
V2[13]="9999.999"
v2[14]="@!"
V2[15]="99.99"
v2[16]="99.99"
V3[1]="Codigo PLU"
V3[2]="Descriáao"         
V3[3]="Emb.Fechada"       
v3[4]="Quant.Emb.Fech."
V3[5]="Emb.Unit†ria"
V3[6]="Quant.Emb.Unit."
V3[7]="Unid.Medida"
V3[8]="Fornecedor"
V3[9]="Preáo de Custo"
v3[10]="Preáo de Venda"
V3[11]="Estoq.Atual"
V3[12]="Estoq.Max."
V3[13]="Estoq.Min."
v3[14]="Tipo"
V3[15]="ICMS"
v3[16]="IPI"
dbedit(06,30,20,78,V1,"pcprods",V2,V3,.T.)
FUNCTION pcprods
PARAMETERS MODO
save screen to telapro1
IF MODO=4
   IF LASTKEY()==27
      set softseek off
      set order to 1
      v_cod = pcprod01->codpro
      rest screen from tela03
      return(0)
   elseif lastkey()==13
      if recc() # 0
         wcodpro = pcprod01->codpro
         v_cod = pcprod01->codpro
         set softseek off
         set order to 1
         rest screen from tela03
         return(0)
      endif
   elseif lastkey()==286
      if cond="2"
         alt_cus()
      endif
   elseif lastkey()==-1
      buscprocod()
   elseif lastkey()==-2
      buscprodes()
   endif
   restore screen from telapro1
   return(2)
endif
return 1

proc alt_cus
setcursor(1)
rodape("ESC-Fim")
boxe(12,37,16,68)                       
setcolor("gr+/b")
@ 13,38 say pcprod01->despro
setcolor(cor)
@ 14,40 say "      Preco de Custo  "
@ 15,50 get pcprod01->precus pict "@E 999.99"
read
setcursor(0)
return
