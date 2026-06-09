boxe(07,00,21,79)
cabecalho(" Contas a Pagar - Inclusao ")
set softseek off
ordemind=dbsetorder()
wcgc_forn = space(14)
Do while lastkey() # 27
   wnum_parc = 1
   store 0 to wnum_nfsc,wnum_dupl,wval_nfsc,wval_parc
   wdta_entr = date()
   wdta_venc = date()
   wtip_entr = space(1)
   wobs_nfsc = space(20)
   setcursor(1)
   rodape("Alt+S-Seleciona Fornecedor ESC-Fim")
   *select 2
   *set order to 1
   set key 287 to sel_forn
   @ 10,04 say "Fornecedor..........:" get wcgc_forn pict "@R 99.999.999/9999-99" valid(dig_cgc(wcgc_forn,.t.))
   read
   select 2
   set order to 1
   set key 287 to
   if lastkey()==27
      select 1
      set curs off
      clear
      exit
   endif
   seek wcgc_forn
   if ! eof()
      setcolor("gr+/b")
      @ 10,45 say pcforn01 -> razfor pict "@!S34"
      setcolor(cor)
      select 1
      @ 11,04 say "N§ Nota  Fiscal.....:" get wnum_nfsc pict "9999999" valid (! empty(wnum_nfsc))
      read
      if lastkey()==27
         set curs off
         clear
         exit
      endif
      set filter to cgc_forn = wcgc_forn
      seek wnum_nfsc
      if eof()
         do while .t.
            @ 12,04 say "Parcela.............:"
            setcolor("gr+/b")
            @ 12,26 say wnum_parc pict "99"
            setcolor(cor)
            @ 13,04 say "Data da Entrada.....:" get wdta_entr
            @ 14,04 say "Data do Vencimento..:" get wdta_venc
            @ 15,04 say "Valor da Nota Fiscal:" get wval_nfsc pict "@E 99,999.99" valid (! empty(wval_nfsc))
            @ 16,04 say "Valor da Parcela....:" get wval_parc pict "@E 99,999.99" valid (valor(.t.))
            @ 17,04 say "N§ Duplicata........:" get wnum_dupl pict "9999999" 
            @ 18,04 say "Compra/Bonif/Despesa:" get wtip_entr pict "!" valid (wtip_entr $ "BCD")
            @ 19,04 say "Observa‡oes.........:" get wobs_nfsc pict "@!"
            read
            if wnum_parc = 1
               wvalor = wval_nfsc
            endif
            if lastkey()==27
               set curs off
               clear
               exit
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
            endif
            if wval_nfsc = 0
               exit
            endif
            rodape("ESC-Fim")
         enddo
         @ 10,45 say space(30)
         @ 08,01 clear to 19,78
         wcgc_forn = space(14)
      else
         aviso(" Nota Fiscal ja cadastrada ")
         @ 11,04 say space(50)
      endif
      set filter to
   else
      aviso(" Fornecedor nao Cadastrado ")
   endif
enddo
select = ' '
dbsetorder(ordemind)
set softseek on
setcursor(0)
clear
return

proc sel_forn
save screen to tela_orig
clear gets
set key 287 to
selecao = "S"
do pcfornbr
restore screen from tela_orig
return
