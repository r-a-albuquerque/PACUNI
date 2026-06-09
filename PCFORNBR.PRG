boxe(07,00,21,79)
cabecalho(" Cadastro de Fornecedores ")
rodape("Alt+Inclui  Alt+Altera  Alt+Exclui  F2-CGC  F3-Razao Social  Use "+chr(24)+" "+chr(25)+" ESC-Fim")
if selecao = "S" .or. selecao = "C"
   select 2
   reindex
else
   Use pcforn01 index pcforni1,pcforni2
endif
set dele on
set softseek on
reindex
declare V1[7],V2[7],V3[7]
V1[1]="CGCFOR"
V1[2]="RAZFOR"
V1[3]="ENDFOR"
V1[4]="MUNFOR"
V1[5]="ESTFOR"
V1[6]="CEPFOR"
V1[7]="TELFOR"
V2[1]="@R 99.999.999/9999-99"
V2[2]="@!"                
V2[3]="@!"
V2[4]="@!"
V2[5]="@!"
V2[6]="99999-999"
V2[7]="(9999) 9999-9999"
V3[1]="C.G.C."
V3[2]="Razao Social"
V3[3]="Endere‡o"
V3[4]="Munic¡pio"
V3[5]="Estado"
V3[6]="CEP"
V3[7]="Telefone/Fax"
dbedit(08,01,20,78,V1,"pcforbr",V2,V3,.T.)
FUNCTION pcforbr
PARAMETERS MODO
save screen to telafor1
IF MODO=4
   if lastkey()==13
      if selecao = "S" .or. selecao = "C"
         if recc() # 0
            wcgc_forn = cgcfor
            set softseek off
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
      do pcfornin
   elseif lastkey()==286
      if reccount()=0
         aviso("Impossivel efetuar operacao")
      else
         do pcfornal
      endif
   elseif lastkey()==274
      if reccount()=0
         aviso("Impossivel efetuar operacao")
      else
         do pcfornex
      endif
   elseif lastkey()==-1
      busccgc()
   elseif lastkey()==-2
      buscrazao()
   endif
   restore screen from telafor1
   return(2)
endif
return 1

proc busccgc
setcursor(1)
corvelha=setcolor()
wcgc = space(14)
setcolor("r/r")
@ 10,30,13,49 box repl(chr(219),9)
setcolor("w+/r,n/w")
@ 10,30 to 13,49
@ 11,31 say "        CGC       "
@ 12,31 get wcgc pict "@R 99.999.999/9999-99" valid(! empty(wcgc))
read
set order to 1
seek wcgc
setcursor(0)
setcolor(corvelha)
return


proc buscrazao
setcursor(1)
corvelha=setcolor()
wrazao = space(31)
setcolor("w+/r,n/w")
@ 10,24,13,56 box repl(chr(219),9)          
@ 10,24 to 13,56                          
@ 11,25 say "         Razao Social          "
@ 12,25 get wrazao pict "@!" valid(! empty(wrazao))
read
set order to 2
seek wrazao
setcursor(0)
setcolor(corvelha)
return

function dig_cgc
parameters l_cgc
private m_cod, m_dig
m_cod:= Left(l_cgc, 12)
m_dig:= Val(right(l_cgc, 2))
ma:= Val(SubStr(m_cod, 12, 1)) * 2
ma:= ma + Val(SubStr(m_cod, 11, 1)) * 3
ma:= ma + Val(SubStr(m_cod, 10, 1)) * 4
ma:= ma + Val(SubStr(m_cod, 9, 1)) * 5
ma:= ma + Val(SubStr(m_cod, 8, 1)) * 6
ma:= ma + Val(SubStr(m_cod, 7, 1)) * 7
ma:= ma + Val(SubStr(m_cod, 6, 1)) * 8
ma:= ma + Val(SubStr(m_cod, 5, 1)) * 9
ma:= ma + Val(SubStr(m_cod, 4, 1)) * 2
ma:= ma + Val(SubStr(m_cod, 3, 1)) * 3
ma:= ma + Val(SubStr(m_cod, 2, 1)) * 4
ma:= ma + Val(SubStr(m_cod, 1, 1)) * 5
mb:= Int(ma / 11)
mb:= 11 - (ma - mb * 11)
if mb = 10 .OR. mb = 11
   mb:= 0
endif
ma:= mb * 2
ma:= ma + Val(SubStr(m_cod, 12, 1)) * 3
ma:= ma + Val(SubStr(m_cod, 11, 1)) * 4
ma:= ma + Val(SubStr(m_cod, 10, 1)) * 5
ma:= ma + Val(SubStr(m_cod, 9, 1)) * 6
ma:= ma + Val(SubStr(m_cod, 8, 1)) * 7
ma:= ma + Val(SubStr(m_cod, 7, 1)) * 8
ma:= ma + Val(SubStr(m_cod, 6, 1)) * 9
ma:= ma + Val(SubStr(m_cod, 5, 1)) * 2
ma:= ma + Val(SubStr(m_cod, 4, 1)) * 3
ma:= ma + Val(SubStr(m_cod, 3, 1)) * 4
ma:= ma + Val(SubStr(m_cod, 2, 1)) * 5
ma:= ma + Val(SubStr(m_cod, 1, 1)) * 6
mc:= Int(ma / 11)
mc:= 11 - (ma - mc * 11)
if mc = 10 .OR. mc = 11
   mc:= 0
endif
ma:= mb * 10 + mc
if ma != m_dig
   aviso("C.G.C. Invalido")
   return .F.
else
   return .T.
endif
return
