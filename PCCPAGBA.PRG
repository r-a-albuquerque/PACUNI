boxe(07,00,21,79)
cabecalho(" Contas a Pagar - Baixa ")
rodape("ESC-Fim")
set softseek off
setcursor(2)
wcgc_forn = pccpag01 -> cgc_forn 
wnum_nfsc = pccpag01 -> num_nfsc 
wnum_parc = pccpag01 -> num_parc 
wdta_entr = pccpag01 -> dta_entr
wdta_venc = pccpag01 -> dta_venc
wval_nfsc = pccpag01 -> val_nfsc 
wval_parc = pccpag01 -> val_parc 
wnum_dupl = pccpag01 -> num_dupl 
wtip_entr = pccpag01 -> tip_entr 
wobs_nfsc = pccpag01 -> obs_nfsc 
wdta_paga = date()
wval_pago = wval_parc
setcolor(cor)
@ 09,04 say "Fornecedor..........:"
@ 10,04 say "N§ Nota  Fiscal.....:" 
@ 11,04 say "Parcela.............:"
@ 12,04 say "Data da Entrada.....:" 
@ 13,04 say "Data do Vencimento..:" 
@ 14,04 say "Valor da Nota Fiscal:" 
@ 15,04 say "Valor da Parcela....:" 
@ 16,04 say "N§ Duplicata........:" 
@ 17,04 say "Compra/Bonif/Despesa:" 
@ 18,04 say "Observa‡oes.........:" 
setcolor("gr+/b")  //fabio
@ 09,26 say pccpag01 -> cgc_forn pict "@R 99.999.999/9999-99"
wcgc = cgc_forn
select 2
seek wcgc
setcolor("gr+/b") //fabio
@ 09,45 say pcforn01 -> razfor pict "@!S34"
select 1
@ 10,26 say pccpag01 -> num_nfsc pict "9999999" 
@ 11,26 say pccpag01 -> num_parc pict "99"
@ 12,26 say pccpag01 -> dta_entr
@ 13,26 say pccpag01 -> dta_venc
@ 14,26 say pccpag01 -> val_nfsc pict "@E 99,999.99" 
@ 15,26 say pccpag01 -> val_parc pict "@E 99,999.99" 
@ 16,26 say pccpag01 -> num_dupl pict "9999999"
@ 17,26 say pccpag01 -> tip_entr pict "!" 
@ 18,26 say pccpag01 -> obs_nfsc pict "@!"
wval_parc = pccpag01 -> val_parc
setcolor(cor)
*@ 09,00 to 22,79
@ 19,04 say "Data do Pagamento...:" get wdta_paga
@ 20,04 say "Valor Pago..........:" get wval_pago pict "@E 99,999.99" valid(valpago(.t.))
read
if lastkey()==27
   setcursor(0)
   cls
   return
endif
confirma("Confirma Pagamento? <S/N>")
if wconf = "S"
   aguarde(" Aguarde, organizando arquivos... ")
   select 3
   append blank
   pcpgefe1 -> cgc_forn = wcgc_forn
   pcpgefe1 -> num_nfsc = wnum_nfsc
   pcpgefe1 -> num_parc = wnum_parc
   pcpgefe1 -> dta_entr = wdta_entr
   pcpgefe1 -> dta_venc = wdta_venc
   pcpgefe1 -> dta_pagt = wdta_paga
   pcpgefe1 -> val_nfsc = wval_nfsc
   pcpgefe1 -> val_parc = wval_parc
   pcpgefe1 -> val_pago = wval_pago
   pcpgefe1 -> num_dupl = wnum_dupl
   pcpgefe1 -> tip_entr = wtip_entr
   pcpgefe1 -> obs_nfsc = wobs_nfsc
   commit 
   select 1
   delete
endif
set softseek on
setcursor(0)
clear
return

