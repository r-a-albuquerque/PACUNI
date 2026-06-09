boxe(07,00,21,79)
cabecalho(" Contas a Receber - Exclusao ")
set softseek off
setcursor(2)
setcolor(cor)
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
@ 09,26 say pccrec01-> num_nfsc pict "9999999" 
@ 10,26 say pccrec01-> num_parc pict "99"
@ 11,26 say pccrec01 -> dta_emis
@ 12,26 say pccrec01 -> dta_venc
@ 13,26 say pccrec01 -> val_nfsc pict "@E 99,999.99" 
@ 14,26 say pccrec01 -> val_parc pict "@E 99,999.99" 
@ 15,26 say pccrec01 -> num_dupl pict "9999999"
@ 16,26 say pccrec01 -> tip_said pict "!" 
@ 17,26 say pccrec01 -> obs_nfsc pict "@!"
setcolor(cor)
*@ 09,00 to 20,79
confirma("Confirma Exclusao? <S/N>")
if wconf = "S"
   aguarde(" Aguarde, organizando arquivos... ")
   delete
endif
setcursor(0)
cls
return

