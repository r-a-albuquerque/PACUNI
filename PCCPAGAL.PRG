boxe(07,00,21,79)
cabecalho(" Contas a Pagar - Altera‡ao ")
rodape("ESC-Fim")
set softseek off
setcursor(2)
setcolor(cor)
@ 10,04 say "Fornecedor..........:"
@ 11,04 say "N§ Nota  Fiscal.....:" 
@ 12,04 say "Parcela.............:"
setcolor("gr+/b")  //fabio
@ 10,26 say pccpag01 -> cgc_forn pict "@R 99.999.999/9999-99"
wcgc = cgc_forn
select 2
seek wcgc
wrazao  = pcforn01 -> razfor
setcolor("gr+/b")
@ 10,45 say wrazao pict "@!S34"
select 1
wval_nfsc = pccpag01 -> val_nfsc
wval_parc = pccpag01 -> val_parc
@ 11,26 say pccpag01 -> num_nfsc pict "9999999"
@ 12,26 say pccpag01 -> num_parc pict "99"
setcolor(cor)
@ 13,04 say "Data da Entrada.....:" get pccpag01 -> dta_entr
@ 14,04 say "Data do Vencimento..:" get pccpag01 -> dta_venc
@ 15,04 say "Valor da Nota Fiscal:" get wval_nfsc pict "@E 99,999.99" valid (! empty(wval_nfsc))
@ 16,04 say "Valor da Parcela....:" get wval_parc pict "@E 99,999.99" valid (valor(.t.))
@ 17,04 say "N§ Duplicata........:" get pccpag01 -> num_dupl pict "9999999"
@ 18,04 say "Compra/Bonif/Despesa:" get pccpag01 -> tip_entr pict "!" valid (tip_entr $ "BCD")
@ 19,04 say "Observa‡oes.........:" get pccpag01 -> obs_nfsc pict "@!"
read
if lastkey()==27
   dbsetorder(1)
   setcursor(0)
   cls
   return
endif
if updated()
   confirma("Confirma Altera‡oes? <S/N>")
   if wconf = "S"
      pccpag01 -> val_nfsc = wval_nfsc 
      pccpag01 -> val_parc = wval_parc 
      aguarde(" Aguarde, organizando arquivos... ")
      commit
      dbsetorder(1)
   endif
endif
set softseek on
setcursor(0)
clear
return

