tela()
cabecalho(" Cadastro de Usuarios ")
rodape("Alt+Inclui Alt+Exclui "+chr(24)+" "+chr(25)+" ESC-Fim")
Use pcusua01 index pcusuai1
set dele on
set softseek on
declare V1[2],V2[2],V3[2]
V1[1]="usuario"
V1[2]="NIVEL"
V2[1]="@!"                
V2[2]="!"                
V3[1]="Usuario"         
V3[2]="Altera Senha"       
@ 07,00 to 20,79 
dbedit(08,01,19,78,V1,"pcusubr",V2,V3,.T.)
FUNCTION pcusubr
PARAMETERS MODO
save screen to telapro1
IF MODO=4
   IF LASTKEY()==27
      clear
      set softseek off
      close data
      return(0)
   elseif lastkey()==279
      do pcusuain
   elseif lastkey()==274
      if senha=0
         aviso("Impossivel efetuar operacao")
      else
        do exc_usuario
      endif
   endif
   restore screen from telapro1
   return(2)
endif
return 1

proc exc_usuario
if nivel="S"
   wnivel="S"
   locate for nivel = wnivel
   if ! eof()

   wnivel="N"
   locate for nivel = wnivel
   if ! eof()
      aviso("Exclua primeiro os usuarios sem permissao")
      return .f.
   endif
endif
confirma("Confirma Excluir Usuario? <S/N>")

