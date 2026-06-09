boxe(07,00,21,79)
cabecalho(" Contas a Receber - Baixa ")
rodape("ESC-Fim")
setcolor(cor_cab)
set softseek off
setcursor(2)
wcod_clie = pccrec01 -> cod_clie 
wnum_nfsc = pccrec01 -> num_nfsc 
wnum_parc = pccrec01 -> num_parc 
wdta_emis = pccrec01 -> dta_emis
wdta_venc = pccrec01 -> dta_venc
wval_nfsc = pccrec01 -> val_nfsc 
wval_parc = pccrec01 -> val_parc 
wnum_dupl = pccrec01 -> num_dupl 
wtip_said = pccrec01 -> tip_said 
wobs_nfsc = pccrec01 -> obs_nfsc 
wdta_paga = date()
wval_pago = wval_parc
setcolor(cor) //fabio
@ 08,04 say "Cliente.............:"
@ 09,04 say "N§ Nota  Fiscal.....:" 
@ 10,04 say "Parcela.............:"
@ 11,04 say "Data da Emissao.....:" 
@ 12,04 say "Data do Vencimento..:" 
@ 13,04 say "Valor da Nota Fiscal:" 
@ 14,04 say "Valor da Parcela....:" 
@ 15,04 say "N§ Duplicata........:" 
@ 16,04 say "Venda/Bonif/Troca...:" 
@ 17,04 say "Observa‡oes.........:" 
setcolor("gr+/b")
@ 08,26 say pccrec01 -> cod_clie pict "99999-9"
wcod = cod_clie
select 2
set order to 1
seek wcod
@ 08,35 say pcclie01 -> nomcli
select 1
@ 09,26 say pccrec01 -> num_nfsc pict "9999999" 
@ 10,26 say pccrec01 -> num_parc pict "99"
@ 11,26 say pccrec01 -> dta_emis
@ 12,26 say pccrec01 -> dta_venc
@ 13,26 say pccrec01 -> val_nfsc pict "@E 99,999.99" 
@ 14,26 say pccrec01 -> val_parc pict "@E 99,999.99" 
@ 15,26 say pccrec01 -> num_dupl pict "9999999"
@ 16,26 say pccrec01 -> tip_said pict "!" 
@ 17,26 say pccrec01 -> obs_nfsc pict "@!"
setcolor(cor)
@ 18,04 say "Data do Pagamento...:" get wdta_paga
@ 19,04 say "Valor Pago..........:" get wval_pago pict "@E 99,999.99" valid(valpago(.t.))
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
   pccaixa1 -> cod_clie = wcod_clie
   pccaixa1 -> num_nfsc = wnum_nfsc
   pccaixa1 -> num_parc = wnum_parc
   pccaixa1 -> dta_emis = wdta_emis
   pccaixa1 -> dta_venc = wdta_venc
   pccaixa1 -> dta_pagt = wdta_paga
   pccaixa1 -> val_nfsc = wval_nfsc
   pccaixa1 -> val_parc = wval_parc
   pccaixa1 -> val_pago = wval_pago
   pccaixa1 -> num_dupl = wnum_dupl
   pccaixa1 -> tip_said = wtip_said
   pccaixa1 -> obs_nfsc = wobs_nfsc
   commit 
   select 1
   delete
endif
set softseek on
setcursor(0)
clear
return

func valpago
if wval_pago > wval_parc .or. empty(wval_pago)
   return .f.
else
   return .t.
endif
return 1

