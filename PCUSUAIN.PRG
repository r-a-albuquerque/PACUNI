tela()
cabecalho(" Cadastro de Usuarios - Inclusao ")
set softseek off
ordemind=dbsetorder()
dbsetorder(1)
Do while lastkey() # 27
   setcursor(1)
   wsenha = space(04)
   wnivel   = " "
   wusuario = space(20)
   rodape("ESC-Fim")
   @ 10,01 say "Senha do Usuario....:" get wsenha pict "9999" valid (! empty(wsenha))
   read
   seek wsenha
   if lastkey()==27
      set curs off
      clear
      exit
   endif
   if eof()
      @ 11,01 say "Nome do Usuario.....:" get wusuario pict "@!"   valid(! empty(wusuario))
      @ 12,01 say "Altera Senha?  <S/N>:" get wnivel   pict "!"    valid(wnivel$ "SN")
      read
      if lastkey() ==27
         set curs off
         clear
         exit
      endif
      confirma("Confirma Inclusao? <S/N>")
      convsen(wsenha)
      @ 20,10 say wsenha
      inkey(0)
      @ 11,00 clear to 19,78
      if wconf = "S"
         select 1
         append blank
         pcusua01 -> senha   = wsenha
         pcusua01 -> usuario = wusuario
         pcusua01 -> nivel   = wnivel
         commit 
      endif
   else
      aviso(" Senha de Acesso ja Cadastrada ")
   endif
   aguarde(" Aguarde, organizando arquivos... ")
enddo
dbsetorder(ordemind)
set softseek on
setcursor(0)
clear
return


function CONVSEN(senha)
tam=len(senha)
do while tam < 4
   senha:= senha + " "
enddo
w_senha:= Asc(SubStr(senha, 1, 1))
w_senha:= w_senha + Asc(SubStr(senha, 2, 1)) * 16
w_senha:= w_senha + Asc(SubStr(senha, 3, 1)) * 256
w_senha:= w_senha + Asc(SubStr(senha, 4, 1)) * 4096
wsenha=w_senha
return wsenha

