boxe(07,00,21,79)
old_cor:=setcolor()
cabecalho(" Cadastro de Produtos - Exclusao ")
@ 09,01 say "Codigo do Produto...:"
@ 10,01 say "Descri‡Æo...........:" 
@ 11,01 say "Emb.Fechada.........:" 
@ 12,01 say "Quant.Emb.Fechada...:" 
@ 13,01 say "Emb.Unit ria........:" 
@ 14,01 say "Quant.Emb.Unit ria..:" 
@ 15,01 say "Unidade de Medida...:" 
@ 16,01 say "Fornecedor..........:" 
@ 17,01 say "Pre‡o de Custo......:" 
@ 18,01 say "Pre‡o de Venda......:" 
@ 19,01 say "Tipo................:"
@ 15,45 say "ICMS................:" 
@ 16,45 say "IPI.................:" 
@ 17,45 say "Estoque Atual.......:"
@ 18,45 say "Estoque M ximo......:" 
@ 19,45 say "Estoque M¡nimo......:" 
setcolor("gr+/b")
@ 09,23 say pcprod01 -> codpro pict "99999-9"
@ 10,23 say pcprod01 -> despro pict "@!"   
@ 11,23 say pcprod01 -> embfec pict "@!"   
@ 12,23 say pcprod01 -> quafec pict "9999" 
@ 13,23 say pcprod01 -> embuni pict "@!"   
@ 14,23 say pcprod01 -> quauni pict "9999" 
@ 15,23 say pcprod01 -> undmed pict "@!"   
@ 16,23 say pcprod01 -> cgcfor pict "@R 99.999.999/9999-99"
@ 17,23 say pcprod01 -> precus pict "@E 9,999.99"
@ 18,23 say pcprod01 -> preven pict "@E 9,999.99"
@ 19,23 say pcprod01 -> tipest pict "@!"
@ 15,67 say pcprod01 -> icmpro pict "99.99"
@ 16,67 say pcprod01 -> ipipro pict "99.99"
@ 17,67 say pcprod01 -> estpro pict "9999.999"
@ 18,67 say pcprod01 -> estmax pict "9999.999"
@ 19,67 say pcprod01 -> estmin pict "9999.999"
confirma("Confirma Exclusao? <S/N>")
if wconf = "S"
   aguarde(" Aguarde, organizando arquivos... ")
   delete
endif
setcolor(old_cor)
setcursor(0)
clear
return


