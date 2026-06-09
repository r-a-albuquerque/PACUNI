boxe(07,00,21,79)
ordem=dbsetorder()
cabecalho(" Contas a Receber - Altera‡ao ")
rodape("ESC-Fim")
set softseek off
setcursor(2)
setcolor(cor) //fabio
@ 08,04 say "Cliente.............:"
@ 09,04 say "N§ Nota  Fiscal.....:" 
@ 10,04 say "Parcela.............:"
setcolor("gr+/b") //fabio
@ 08,26 say pccrec01 -> cod_clie pict "99999-9"
wcod = cod_clie
select 2
set order to 1
seek wcod
@ 08,35 say pcclie01 -> nomcli
select 1
wval_nfsc = pccrec01 -> val_nfsc
wval_parc = pccrec01 -> val_parc
@ 09,26 say pccrec01-> num_nfsc pict "9999999"
@ 10,26 say pccrec01-> num_parc pict "99"
setcolor(cor)
@ 11,04 say "Data da Entrada.....:" get pccrec01 -> dta_emis
@ 12,04 say "Data do Vencimento..:" get pccrec01 -> dta_venc
@ 13,04 say "Valor da Nota Fiscal:" get wval_nfsc pict "@E 99,999.99" valid (! empty(wval_nfsc))
@ 14,04 say "Valor da Parcela....:" get wval_parc pict "@E 99,999.99" valid (valor(.t.))
@ 15,04 say "N§ Duplicata........:" get pccrec01 -> num_dupl pict "9999999"
@ 16,04 say "Venda/Bonif/Troca...:" get pccrec01 -> tip_said pict "!" valid (tip_said $ "VBT")
@ 17,04 say "Observa‡oes.........:" get pccrec01 -> obs_nfsc pict "@!"
read
if lastkey()==27
   set softseek on
   dbsetorder(ordem)
   setcursor(0)
   cls
   return
endif
if updated()
   confirma("Confirma Altera‡oes? <S/N>")
   if wconf = "S"
      pccrec01 -> val_nfsc = wval_nfsc 
      pccrec01 -> val_parc = wval_parc 
      aguarde(" Aguarde, organizando arquivos... ")
      commit
   endif
endif
set softseek on
dbsetorder(ordem)
setcursor(0)
clear
return

