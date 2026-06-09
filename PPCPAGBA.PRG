tela()
cabecalho(" Contas a Pagar - Baixa ")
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
   rodape("ESC-Fim")
   select 2
   @ 10,08 say "Fornecedor..........:" get wcgc_forn pict "@R 99.999.999/9999-99" valid (! empty(wcgc_forn))
   read
   if lastkey()==27
      select 1
      set curs off
      clear
      exit
   endif
   seek wcgc_forn
   if ! eof()
      @ 10,50 say upforn01 -> razfor
      select 1
      @ 11,08 say "N§ Nota  Fiscal.....:" get wnum_nfsc pict "9999999" valid (! empty(wnum_nfsc))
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
            @ 12,08 say "Parcela.............:"
            setcolor("gr+/b")
            @ 12,30 say wnum_parc pict "9"
            setcolor(cor)
            @ 13,08 say "Data da Entrada.....:" get wdta_entr
            @ 14,08 say "Data do Vencimento..:" get wdta_venc
            @ 15,08 say "Valor da Nota Fiscal:" get wval_nfsc pict "@E 99,999.99" valid (! empty(wval_nfsc))
            @ 16,08 say "Valor da Parcela....:" get wval_parc pict "@E 99,999.99" valid (! empty(wval_parc))
            @ 17,08 say "N§ Duplicata........:" get wnum_dupl pict "9999999"
            @ 18,08 say "Compra/Bonif/Despesa:" get wtip_entr pict "!" valid (wtip_entr $ "BCD")
            @ 19,08 say "Observa‡oes.........:" get wobs_nfsc pict "@!"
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
               upcpag01 -> cgc_forn = wcgc_forn
               upcpag01 -> num_nfsc = wnum_nfsc
               upcpag01 -> num_parc = wnum_parc
               upcpag01 -> dta_entr = wdta_entr
               upcpag01 -> dta_venc = wdta_venc
               upcpag01 -> val_nfsc = wvalor
               *upcpag01 -> val_nfsc = wval_nfsc
               upcpag01 -> val_parc = wval_parc
               upcpag01 -> num_dupl = wnum_dupl
               upcpag01 -> tip_entr = wtip_entr
               upcpag01 -> obs_nfsc = wobs_nfsc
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
      else
         aviso(" Nota Fiscal ja cadastrada ")
         @ 11,08 say space(50)
      endif
      set filter to
   else
      aviso(" Fornecedor nao Cadastrado ")
   endif
enddo
dbsetorder(ordemind)
set softseek on
setcursor(0)
clear
return

