boxe(07,00,21,79)
cabecalho(" Contas a Receber - Inclusao ")
set softseek off
ordemind=dbsetorder()
wcgc_clie = space(14)
Do while lastkey() # 27
   select 3
   wnum_parc = 1
   store 0 to wnum_nfsc,wnum_dupl,wval_nfsc,wval_parc
   wdta_emis = date()
   wdta_venc = date()
   wtip_said = space(1)
   wobs_nfsc = space(20)
   setcursor(1)
   rodape("Alt+S-Seleciona Cliente ESC-Fim")
   select 4
   set order to 3
   set key 287 to sel_clie
   @ 08,08 say "Cliente.............:" get wcgc_clie pict "@R 99.999.999/9999-99" valid (! empty(wcgc_clie))
   read
   set key 287 to
   seek wcgc_clie
   if ! eof()
      @ 08,50 say pcclie01 -> nomcli
      select 3
      @ 09,08 say "N§ Nota  Fiscal.....:" get wnum_nfsc pict "9999999" valid (! empty(wnum_nfsc))
      read
      set filter to cgc_clie = wcgc_clie
      seek wnum_nfsc
      if eof()
         do while .t.
            @ 10,08 say "Parcela.............:"
            setcolor("gr+/b") //fabio
            @ 11,30 say wnum_parc pict "99"
            setcolor(cor) //fabio
            @ 12,08 say "Data da Emissao.....:" get wdta_emis
            @ 13,08 say "Data do Vencimento..:" get wdta_venc
            @ 14,08 say "Valor da Nota Fiscal:" get wval_nfsc pict "@E 99,999.99" valid (! empty(wval_nfsc))
            @ 15,08 say "Valor da Parcela....:" get wval_parc pict "@E 99,999.99" valid (valor(.t.))
            @ 16,08 say "N§ Duplicata........:" get wnum_dupl pict "9999999"
            @ 17,08 say "Venda/Bonif/Troca...:" get wtip_said pict "!" valid (wtip_said $ "VBT")
            @ 18,08 say "Observa‡oes.........:" get wobs_nfsc pict "@!"
            read
            if wnum_parc = 1
               wvalor = wval_nfsc
            endif
            confirma("Confirma Inclusao? <S/N>")
            if wconf = "S"
               aguarde(" Aguarde, organizando arquivos... ")
               append blank
               pccrec01 -> cgc_clie = wcgc_clie
               pccrec01 -> num_nfsc = wnum_nfsc
               pccrec01 -> num_parc = wnum_parc
               pccrec01 -> dta_emis = wdta_emis
               pccrec01 -> dta_venc = wdta_venc
               pccrec01 -> val_nfsc = wvalor
               pccrec01 -> val_parc = wval_parc
               pccrec01 -> num_dupl = wnum_dupl
               pccrec01 -> tip_said = wtip_said
               pccrec01 -> obs_nfsc = wobs_nfsc
               commit 
               wnum_parc = wnum_parc + 1
               wval_nfsc = wval_nfsc - wval_parc
               wval_parc = 0
            endif
            if wval_nfsc = 0
               exit
            endif
            rodape("ESC-Fim")
         enddo
         @ 10,50 say space(30)
         @ 11,08 clear to 20,78
         wcgc_forn = space(14)
         exit
      else
         aviso(" Nota Fiscal ja cadastrada ")
         @ 11,08 say space(50)
      endif
      set filter to
   else
      aviso(" Cliente nao Cadastrado ")
   endif
enddo
selecao = ' '
select 2
@ 06,00 clear to 23,79
dbsetorder(ordemind)
set softseek on
setcursor(0)
return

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
