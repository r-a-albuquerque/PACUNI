boxe(07,00,21,79)
cabecalho(" Cadastro de Fornecedores - Altera‡Æo ")
setcursor(2)
rodape("ESC-Fim",2)
@ 09,08 say "C.G.C. do Fornecedor:"
setcolor("gr+/b")
@ 09,30 say pcforn01 -> cgcfor pict "@R 99.999.999/9999-99"
setcolor(cor)
@ 10,08 say "Razao Social........:" get pcforn01 -> razfor pict "@!"
@ 11,08 say "Endere‡o............:" get pcforn01 -> endfor pict "@!" 
@ 12,08 say "Munic¡pio...........:" get pcforn01 -> munfor pict "@!" 
@ 13,08 say "Estado..............:" get pcforn01 -> estfor pict "@!"
@ 14,08 say "CEP.................:" get pcforn01 -> cepfor pict "99999-999"
@ 15,08 say "Telefone/Fax........:" get pcforn01 -> telfor pict "@R (9999) 9999-9999"
read
if lastkey() ==27
   setcursor(0)
   cls
   return
endif
if updated()
   confirma("Confirma Altera‡äes? <S/N>")
   if wconf = "S"
      commit
   endif
endif
aguarde(" Aguarde, organizando arquivos... ")
setcursor(0)
clear
return

