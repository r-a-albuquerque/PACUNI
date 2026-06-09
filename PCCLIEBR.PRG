boxe(07,00,21,79)
cabecalho(" Cadastro de Clientes ")
rodape("Alt+Inclui Alt+Altera Alt+Exclui F2-Codigo F3-Nome F4-CGC Use "+chr(24)+" "+chr(25)+" ESC-Fim")
if selecao = "S"
   select 2
elseif selecao = "C"
   select 4
elseif selecao = ' '
   Use pcclie01 index pccliei1,pccliei2,pccliei3
endif
set dele on
set softseek on
declare V1[11],V2[11],V3[11]
V1[1]="CODCLI"
V1[2]="NOMCLI"
V1[3]="CGCCLI"
V1[4]="INSCLI"
V1[5]="ENDCLI"
V1[6]="BAICLI"
V1[7]="MUNCLI"
V1[8]="ESTCLI"
V1[9]="FONCLI"
v1[10]="CEPCLI"
v1[11]="CONCLI"
V2[1]="99999-9"
V2[2]="@!"                
V2[3]="@R 99.999.999/9999-99"                
V2[4]="999.999.999.999"
V2[5]="@!"
V2[6]="@!"
V2[7]="@!"
V2[8]="@!"
V2[9]="(9999) 9999-9999"
V2[10]="99999-999"
V2[11]="@!"
V3[1]="Codigo"
V3[2]="Nome"
V3[3]="C.G.C DO Cliente"
V3[4]="Inscr.Estadual"
V3[5]="Endereco"
V3[6]="Bairro"
V3[7]="Municipio"
V3[8]="Estado"
V3[9]="Telefone"
V3[10]="CEP"
V3[11]="Contato"
dbedit(08,01,20,78,V1,"pcclibr",V2,V3,.T.)
FUNCTION pcclibr
PARAMETERS MODO
save screen to telacli1
IF MODO=4
   if lastkey()==13
      if selecao = "S" .or. selecao = "C"
         if recc() # 0
            wcgc_clie = cgccli
            wcod_clie = codcli
            return(0)
         endif
      endif
   endif
   IF LASTKEY()==27
      if selecao = "S" .or. selecao = "C"
         return(0)
      else
         set softseek off
         close data
         return(0)
      endif
   elseif lastkey()==279
      do pccliein
   elseif lastkey()==286
      if recc() = 0 .or. deleted()
         aviso("Impossivel efetuar operacao")
      else
         do pcclieal
      endif
   elseif lastkey()==274
      if reccount()=0
         aviso("Impossivel efetuar operacao")
      else
         do pcclieex
      endif
   elseif lastkey()==-1
      busccod()
   elseif lastkey()==-2
      buscnome()
   elseif lastkey()==-3
      buscgc()
   endif
   restore screen from telacli1
   return(2)
endif
return 1

proc busccod
setcursor(1)
corvelha=setcolor()
wcod = 0
setcolor("r/r")
@ 10,30,13,40 box repl(chr(219),9)
setcolor("w+/r,n/w")
@ 10,30 to 13,40
@ 11,31 say " Codigo  "
@ 12,32 get wcod pict "9999-9" valid(! empty(wcod))
read
set order to 1
seek wcod
setcursor(0)
setcolor(corvelha)
return


proc buscnome
setcursor(1)
corvelha=setcolor()
wnome = space(31)
setcolor("w+/r,n/w")
@ 10,19,13,51 box repl(chr(219),9)
@ 10,19 to 13,51                          
@ 11,20 say "       Nome do Cliente         "
@ 12,20 get wnome pict "@!" valid(! empty(wnome))
read
set order to 2
seek wnome
setcursor(0)
setcolor(corvelha)
return

proc buscgc
setcursor(1)
corvelha=setcolor()
wcgc = space(14)
setcolor("r/r")
@ 10,30,13,49 box repl(chr(219),9)
setcolor("w+/r,n/w")
@ 10,30 to 13,49
@ 11,31 say "       CGC        "
@ 12,31 get wcgc pict "@R 99.999.999/9999-99" valid(! empty(wcgc))
read
set order to 3
seek wcgc
setcursor(0)
setcolor(corvelha)
return
