boxe(07,00,21,79)
cabecalho(" Contas a Pagar - Exclusao ")
setcursor(2)
setcolor(cor)
@ 10,04 say "Fornecedor..........:"
@ 11,04 say "N§ Nota  Fiscal.....:" 
@ 12,04 say "Parcela.............:"
@ 13,04 say "Data da Entrada.....:" 
@ 14,04 say "Data do Vencimento..:" 
@ 15,04 say "Valor da Nota Fiscal:" 
@ 16,04 say "Valor da Parcela....:" 
@ 17,04 say "N§ Duplicata........:" 
@ 18,04 say "Compra/Bonif/Despesa:" 
@ 19,04 say "Observa‡oes.........:" 
setcolor("gr+/b") //fabio
@ 10,26 say pccpag01 -> cgc_forn pict "@R 99.999.999/9999-99"
wcgc = cgc_forn
select 2
seek wcgc
@ 10,45 say pcforn01 -> razfor pict "@!S34"
select 1
@ 11,26 say pccpag01-> num_nfsc pict "9999999" 
@ 12,26 say pccpag01-> num_parc pict "99"
@ 13,26 say pccpag01 -> dta_entr
@ 14,26 say pccpag01 -> dta_venc
@ 15,26 say pccpag01 -> val_nfsc pict "@E 99,999.99" 
@ 16,26 say pccpag01 -> val_parc pict "@E 99,999.99" 
@ 17,26 say pccpag01 -> num_dupl pict "9999999"
@ 18,26 say pccpag01 -> tip_entr pict "!" 
@ 19,26 say pccpag01 -> obs_nfsc pict "@!"
*** setcolor(cor)
*** @ 09,00 to 20,79
confirma("Confirma Exclusao? <S/N>")
if wconf = "S"
   aguarde(" Aguarde, organizando arquivos... ")
   delete
endif
setcursor(0)
setcolor(cor)
cls
return

