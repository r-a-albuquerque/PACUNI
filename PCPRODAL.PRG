boxe(07,00,21,79)
set softseek off
cabecalho(" Cadastro de Produtos - Altera‡ao ")
setcursor(2)
rodape("ESC-Fim")
@ 09,01 say "Codigo do Produto...:"
setcolor("gr+/b")
@ 09,23 say pcprod01 -> codpro pict "99999-9"
setcolor(cor)
wembfec = pcprod01 -> embfec
wembuni = pcprod01 -> embuni
wundmed = pcprod01 -> undmed
wcgcfor = pcprod01 -> cgcfor
if pcprod01->tipest="MANUFATURADO"
   wtipo="1"
elseif pcprod01->tipest="MATERIA-PRIMA"
   wtipo="2"
endif
@ 10,01 say "Descri‡ao...........:" get pcprod01 -> despro pict "@!"   valid(! empty(despro))
@ 11,01 say "Emb.Fechada.........:" get wembfec pict "@!"   valid(validacao(wembfec,.t.))
@ 12,01 say "Quant.Emb.Fechada...:" get pcprod01 -> quafec pict "9999" valid(! empty(quafec))
@ 13,01 say "Emb.Unit ria........:" get wembuni pict "@!"   valid(validacao(wembuni,.t.))
@ 14,01 say "Quant.Emb.Unit ria..:" get pcprod01 -> quauni pict "9999" valid(! empty(quauni))
@ 15,01 say "Unidade de Medida...:" get wundmed pict "@!"   valid(validacao(wundmed,.t.))
@ 16,01 say "Fornecedor..........:" get wcgcfor pict "@R 99.999.999/9999-99" valid(procura(.t.) .or. empty(wcgcfor))
@ 17,01 say "Pre‡o de Custo......:" get pcprod01 -> precus pict "@E 9,999.99"
@ 18,01 say "Pre‡o de Venda......:" get pcprod01 -> preven pict "@E 9,999.99"
@ 19,01 say "Tipo.(1/2)..........:" get wtipo   pict "9" valid(wtipo$ "12")
@ 20,01 say "(1-Manufaturado / 2-Materia-Prima)"
@ 15,45 say "ICMS................:" get pcprod01 -> icmpro pict "99.99"
@ 16,45 say "IPI.................:" get pcprod01 -> ipipro pict "99.99"
@ 17,45 say "Estoque Atual.......:" get pcprod01 -> estpro pict "9999.999"
@ 18,45 say "Estoque M ximo......:" get pcprod01 -> estmax pict "9999.999" valid(! empty(pcprod01->estmax))
@ 19,45 say "Estoque M¡nimo......:" get pcprod01 -> estmin pict "9999.999" valid(! empty(pcprod01->estmin))
read
if lastkey() ==27
   set softseek on
   setcursor(0)
   clear
   return
endif
if updated()
   confirma("Confirma Altera‡oes? <S/N>")
   if wconf = "S"
      aguarde(" Aguarde, organizando arquivos... ")
      pcprod01 -> embfec = wembfec 
      pcprod01 -> embuni = wembuni 
      pcprod01 -> undmed = wundmed 
      pcprod01 -> cgcfor = wcgcfor
      if wtipo ="1"
         pcprod01 -> tipest = "MANUFATURADO"
      elseif wtipo ="2"
         pcprod01 -> tipest = "MATERIA-PRIMA"
      endif
      commit
   endif
endif
set softseek on
setcursor(0)
clear
return


