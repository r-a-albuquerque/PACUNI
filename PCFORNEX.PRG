boxe(07,00,21,79)
old_cor:=setcolor()
cabecalho(" Cadastro de Fornecedores - Exclus∆o ")
@ 09,08 say "C.G.C. do Fornecedor:"
@ 10,08 say "Raz∆o Social........:" 
@ 11,08 say "Endereáo............:" 
@ 12,08 say "Munic°pio...........:" 
@ 13,08 say "Estado..............:" 
@ 14,08 say "CEP.................:" 
@ 15,08 say "Telefone/Fax........:" 
setcolor("gr+/b")
@ 09,30 say pcforn01 -> cgcfor pict "@R 99.999.999/9999-99"
@ 10,30 say pcforn01 -> razfor pict "@!"
@ 11,30 say pcforn01 -> endfor pict "@!" 
@ 12,30 say pcforn01 -> munfor pict "@!" 
@ 13,30 say pcforn01 -> estfor pict "@!"
@ 14,30 say pcforn01 -> cepfor pict "99999-999"
@ 15,30 say pcforn01 -> telfor pict "@R (9999) 9999-9999"
confirma("Confirma Exclus∆o? <S/N>")
if wconf = "S"
   delete
endif
aguarde(" Aguarde, organizando arquivos... ")
setcolor(old_cor)
setcursor(0)
clear
return

