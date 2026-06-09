if opensa=1
   entrada()
elseif opensa = 2
   devolucao()
endif
close all
return


*******************************************************************************************
proc entrada()
setcursor(1)
private fim_nota:="N"
saida="N"
wtotal:=0
select 1
use pcprod01 index pcprodi1,pcprodi2                     //produtos
if reccount()=0
   aviso("ATENCAO! Impossivel realizar vendas, nÆo h  produtos cadastrados !")
   close data
   return
endif
select 2
use pcforn01 index pcforni1,pcforni2            //forneced.
select 3
use pccpag01 index pccpagi1                     //vendas
select 4
use pciteent
boxe(07,00,21,79)
do while (.t.)
   cabecalho(" Entrada de Mercadorias ")
   rodape("ALT+S-Seleciona Fornecedor ESC-Fim")
   wcgc_forn:=space(14)
   wnotfis:=0
   wvalnf:=0
   wdesnf:=0
   wajunf:=0
   if lastkey()==27
      exit
   endif
   set key 287 to sel_forn
   select 2
   @ 08,01 say "Fornecedor:" get wcgc_forn pict "@R 99.999.999/9999-99" valid(dig_cgc(wcgc_forn,.t.))
   read
   set order to 1
   volta_nf:="N"
   if lastkey()==27
      exit
   endif
   seek wcgc_forn
   if eof()
      aviso("Fornecedor nao cadastrado")
   else
      set key 287 to
      setcolor("gr+/b")
      @ 08,34 say pcforn01->razfor
      setcolor(cor)
      do while .t.
         @ 09,01 say "N.Fiscal..:" get wnotfis pict "9999999" valid (! empty(wnotfis))
         read
         if lastkey()==27
            exit
         endif
         select 3
         seek wnotfis
         if ! eof()
            aviso("Nota Fiscal ja cadastrada.")
         else
            rodape("ESC-Fim")
            @ 09,20 say "Valor N.F:" get wvalnf pict "@E 999,999.99" valid (! empty(wvalnf))
            @ 09,41 say "Descontos:" get wdesnf pict "@E 99,999.99"             
            @ 09,61 say "Ajustes:"   get wajunf pict "@E 99,999.99"
            read
            if lastkey()=27
               close all
               return
            endif
            rol_entr()
            boxe(07,00,21,79)
            exit
         endif
      enddo         
   endif
   loop
enddo
close all
return

************************************************************************************
************************************************************************************

proc rol_entr
if volta_nf="N"
   private v_codpro[90 + 1]
   private v_qtvend[90 + 1]
   private v_precus[90 + 1]
   private v_despro[90 + 1]
   private v_totpro[90 + 1]
   afill(v_codpro, 0)
   afill(v_precus, 0)
   afill(v_qtvend, 0)
   afill(v_despro, space(30))
   afill(v_totpro, 0)
   public g_ind
   g_ind:= 1
   m_lin:= 14
   v_cod=0
   volta="N"
   @ 10,00 say chr(195)+repl(chr(196),78)+chr(180)
   @ 11,01 say "Codigo"
   @ 11,10 say "Descricao"
   @ 11,42 say "Preco"
   @ 11,55 say "Quantidade"
   @ 11,70 say "Total"
   @ 12,00 say chr(195)+repl(chr(196),78)+chr(180)
   select 1
endif
do while (.T.)
   cabecalho(" Entrada de Mercadorias ")
   rodape("ESC-Fim  F2-Confirma Entrada  F3-Tira Produto  F4-Seleciona Produto  Use "+chr(24)+" "+chr(25)+"")
   set softseek off
   if volta="S"
      return(0)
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
      select 2
      return 1 
   endif
   if lastkey() # 5 .and. lastkey() # -2 .and. lastkey() # -3 .and. lastkey() # -1
      if (ascan(v_codpro, v_codpro[g_ind], 1, g_ind - 1) > 0)
         aviso("Produto Repetido")
         loop
      else
         seek v_codpro[g_ind]
         if eof()
            aviso("Produto nao cadastrado")
            loop
         else
            setcolor("gr+/b")
            v_despro[g_ind]=pcprod01->despro
            v_precus[g_ind]=pcprod01->precus
            @ m_lin,10 say v_despro[g_ind]
            @ m_lin, 42 say v_precus[g_ind] pict "@E 999.99"
            setcolor(cor)
            @ m_lin, 56 get v_qtvend[g_ind] picture "9999.999" valid (! empty(v_qtvend[g_ind]))
            read
            v_totpro[g_ind]=v_qtvend[g_ind] * v_precus[g_ind]
            totalen()
            setcolor("gr+/b")
            @ m_lin, 68 say v_totpro[g_ind] pict "@E 999,999.99"
            setcolor(cor)
         endif
      endif
   endif
   if LastKey() == -3
      prods("2")
      v_codpro[g_ind]=v_cod
      loop
   endif
   if LastKey() == 5
      if g_ind > 1
         g_ind:= g_ind - 1
         if m_lin > 14
            m_lin:= m_lin - 2
         else
            Scroll(14, 1, 20, 78, -2)
            setcolor("gr+/b")
            seek v_codpro[g_ind]
            v_despro[g_ind]=pcprod01->despro
            v_precus[g_ind]=pcprod01->precus
            v_totpro[g_ind]=v_qtvend[g_ind] * v_precus[g_ind]
            @ m_lin,01 say v_codpro[g_ind] pict "9999-9"
            @ m_lin,10 say v_despro[g_ind]
            @ m_lin,56 say v_qtvend[g_ind] pict "9999.999"
            @ m_lin,42 say v_precus[g_ind] pict "@E 999.99"
            @ m_lin,68 say v_totpro[g_ind] pict "@E 999,999.99"
            setcolor(cor)
         endif
      endif
      loop
   elseif (LastKey() == -1)
      totalen()
      if str(wtotal) # str(((wvalnf-wdesnf)+wajunf))
         aviso("Soma dos itens nao bate com o total da nota")
         @ 09,20 say "Valor N.F:" get wvalnf pict "@E 999,999.99" valid (! empty(wvalnf))
         @ 09,41 say "Descontos:" get wdesnf pict "@E 99,999.99"             
         @ 09,61 say "Ajustes:"   get wajunf pict "@E 99,999.99"
         read
         loop
      else
         c_pagar()
         select 2
         volta_nf="N"
         return(0)
      endif
      loop
   elseif (LastKey() == -2)
      adel(v_codpro, g_ind)
      adel(v_qtvend, g_ind)
      v_codpro[91]:= 0
      v_qtvend[91]:= 0
      g_ind_bkp:= g_ind
      m_lin_bkp:= m_lin
      @ m_lin,01 clear to 20,78
      do while (m_lin <= 20 .AND. g_ind <= 90 .AND. !Empty(v_codpro[g_ind]))
         seek strzero(v_codpro[g_ind], 6)
         if (!EOF())
            setcolor("gr+/b")
            v_despro[g_ind]=pcprod01->despro
            v_precus[g_ind]=pcprod01->precus
            v_totpro[g_ind]=v_qtvend[g_ind] * v_precus[g_ind]
            @ m_lin,01 say v_codpro[g_ind] pict "9999-9"
            @ m_lin,10 say v_despro[g_ind]
            @ m_lin,56 say v_qtvend[g_ind] pict "9999.999"
            @ m_lin,42 say v_precus[g_ind] pict "@E 999.99"
            @ m_lin,68 say v_totpro[g_ind] pict "@E 999,999.99"
         endif
         m_lin:= m_lin + 2
         g_ind:= g_ind + 1
      enddo
      g_ind:= g_ind_bkp
      m_lin:= m_lin_bkp
      totalen()
      setcolor(cor)
      loop
   endif
   g_ind:= g_ind + 1
   if (g_ind > 90)
       g_ind:= 90
       loop
   endif
   m_lin:= m_lin + 2
   if (m_lin > 20)
       m_lin:= 20
       Scroll(14, 1, 20, 78, 2)
       setcolor("gr+/b")
       seek v_codpro[g_ind]
       v_despro[g_ind]=pcprod01->despro
       v_precus[g_ind]=pcprod01->precus
       v_totpro[g_ind]=v_qtvend[g_ind] * v_precus[g_ind]
       @ m_lin,01 say v_codpro[g_ind] pict "9999-9"
       @ m_lin,10 say v_despro[g_ind]
       @ m_lin,56 say v_qtvend[g_ind] pict "9999.999"
       @ m_lin,42 say v_precus[g_ind] pict "@E 999.99"
       @ m_lin,68 say v_totpro[g_ind] pict "@E 999,999.99"
       setcolor(cor)
   endif
enddo
*release G_IND
select 2
return

**************************************************************************************************
proc c_pagar
clear gets
wtotal=0
save screen to tela02
confirma("Confirma Entrada? <S/N>")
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
          wtotal=v_qtvend[cont]*v_precus[cont]+wtotal  
       endif
   next
   if wtotal > 0
      boxe(07,00,21,79)
      cabecalho(" Contas a Pagar - Inclusao ")
      set softseek off
      ordemind=dbsetorder()
      wcod_forn = wcgc_forn
      Do while .t.  
         select 3
         wnum_parc = 1
         store 0 to wnum_nfsc,wnum_dupl  &&&,wval_nfsc,wval_parc //alteracao Fabio
         wnum_nfsc = wnotfis
         wval_nfsc = wtotal
         wval_parc = wtotal
         wdta_emis = date()
         wdta_venc = date()
         wtip_entr = space(1)
         wobs_nfsc = space(20)
         wfor_paga = space(10)
         rodape("Confirme os dados da NF")
         setcursor(1)
         select 2
         set order to 1
         seek wcod_forn
         setcolor(cor)
         @ 09,01 say "Fornecedor..........:" 
         setcolor("gr+/b")
         @ 09,23 say pcforn01 -> cgcfor pict "@R 99.999.999/9999-99"
         @ 09,42 say pcforn01 -> razfor pict "@!S36"
         setcolor(cor)
         do while .t.
            @ 10,01 say "N§ Nota  Fiscal.....:"
            set color to gr+/b
            @ 10,23 say wnum_nfsc 
            select 3
            set filter to cod_forn = wcod_forn
            do while .t.
               rodape("Confirme os dados da NF")
               setcolor(cor)
               @ 11,01 say "Parcela.............:" 
               @ 14,01 say "Valor da Nota Fiscal:"
               setcolor("gr+/b")
               @ 11,23 say wnum_parc pict "9" 
               @ 14,23 say wval_nfsc pict "@E 9,999,999.99"
               setcolor(cor)
               @ 12,01 say "Data da Entrada.....:" get wdta_emis 
               @ 13,01 say "Data do Vencimento..:" get wdta_venc 
               @ 15,01 say "Valor da Parcela....:" get wval_parc pict "@E 9,999,999.99" valid (valor(.t.))         //alteracao Fabio
               @ 16,01 say "N§ Duplicata........:" get wnum_dupl pict "9999999"                                 //alteracao Fabio
               @ 17,01 say "Compra/Bonif/Despesa:" get wtip_entr pict "!" valid (wtip_entr $ "CBD")             //alteracao Fabio
               @ 18,01 say "Observa‡oes.........:" get wobs_nfsc pict "@!"                                      //alteracao Fabio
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
                  pccpag01 -> cgc_forn = wcod_forn
                  pccpag01 -> num_nfsc = wnum_nfsc
                  pccpag01 -> num_parc = wnum_parc
                  pccpag01 -> dta_entr = wdta_emis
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
         exit
      enddo
      rodape("Aguarde, atualizando estoque...")
      for cont = 1 to 30
         wquant = v_qtvend[cont]
         codige = v_codpro[cont]
         select 1
         if codige=0
            exit
         endif
         seek codige
         if ! eof()
            west = estpro + wquant
            pcprod01->estpro = west
            pcprod01->precus = v_precus[cont]
            select 4
            append blank
            pciteent->num_nfsc = wnum_nfsc
            pciteent->cod_prod = v_codpro[cont]
            pciteent->qtd_prod = v_qtvend[cont]
            pciteent->pre_entr = v_precus[cont]
            pciteent->cgc_forn = wcod_forn
            pciteent->val_nfsc = wtotal
            pciteent->dta_entr = date()
            commit
            west=0
         endif
      next
   endif
endif
select 3
set filter to
select 2
volta="S"
return(0)



************************************************************************************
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
         @ 10,01 say "N§ Nota Fiscal......:" get wntfisc pict "9999999" valid (!empty(wntfisc))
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

***************************************************************************************************
proc sel_clie
save screen to tela_orig
clear gets
set key 287 to
selecao = "C"
do pccliebr
restore screen from tela_orig
return

***************************************************************************************************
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

***************************************************************************************************
func valor
if wval_parc > wval_nfsc .or. empty(wval_parc)
   return .f.
else
   return .t.
endif
return 1
***************************************************************************************************

proc totalen
set fixed on
set decimals to 2
wtotal:=0
for cont = 1 to 30
    codige = v_codpro[cont]
    select 1
    seek codige
    if ! eof()
       wtotal=v_qtvend[cont]*v_precus[cont]+wtotal  
    endif
next
set decimals to 3
set fixed off
return(wtotal)

