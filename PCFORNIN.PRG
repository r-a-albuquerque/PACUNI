boxe(07,00,21,79)
cabecalho(" Cadastro de Fornecedores - Inclusao ")
set softseek off
dbsetorder(1)
Do while lastkey() # 27
   setcursor(1)
   wcgcfor= space(14)
   wrazfor= space(40)
   wendfor= space(30)
   wmunfor= space(30)
   westfor= space(2)
   wcepfor= space(9)
   wtelfor= 0
   rodape("ESC-Fim",2)
   @ 09,08 say "C.G.C. do Fornecedor:" get wcgcfor pict "@R 99.999.999/9999-99" valid(dig_cgc(wcgcfor,.t.))
   read
   seek wcgcfor
   if lastkey()==27
      set curs off
      clear
      exit
   endif
   if eof()
      @ 10,08 say "Raz∆o Social........:" get wrazfor pict "@!"
      @ 11,08 say "Endereáo............:" get wendfor pict "@!" 
      @ 12,08 say "Munic°pio...........:" get wmunfor pict "@!" 
      @ 13,08 say "Estado..............:" get westfor pict "@!"
      @ 14,08 say "CEP.................:" get wcepfor pict "99999-999"
      @ 15,08 say "Telefone/Fax........:" get wtelfor pict "@R (9999) 9999-9999"
      read
      if lastkey() ==27
         set curs off
         clear
         exit
      endif
      confirma("Confirma Inclusao? <S/N>")
      @ 09,08 clear to 16,78
      if wconf = "S"
         append blank
         pcforn01 -> cgcfor  = wcgcfor
         pcforn01 -> razfor  = wrazfor
         pcforn01 -> endfor  = wendfor
         pcforn01 -> munfor  = wmunfor
         pcforn01 -> estfor  = westfor
         pcforn01 -> cepfor  = wcepfor
         pcforn01 -> telfor  = wtelfor
         commit 
      endif
   else
      aviso(" Fornecedor ja Cadastrado ")
   endif
   aguarde(" Aguarde, organizando arquivos... ")
enddo
set softseek on
setcursor(0)
clear
return

