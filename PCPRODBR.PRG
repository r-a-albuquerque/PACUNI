boxe(07,00,21,79)
cabecalho(" Cadastro de Produtos ")
rodape("Alt+Inclui Alt+Altera Alt+Exclui F2-Codigo F3-Descri‡ao "+chr(24)+" "+chr(25)+" ESC-Fim")
select 1
Use pcprod01 index pcprodi1,pcprodi2
select 2
use pcforn01 index pcforni1
select 1
set dele on
set softseek on
declare V1[16],V2[16],V3[16]
V1[1]="verprod(CODPRO)"
V1[2]="DESPRO"
V1[3]="EMBFEC"
V1[4]="QUAFEC"
V1[5]="EMBUNI"
V1[6]="QUAUNI"
V1[7]="UNDMED"
V1[8]="CGCFOR"
V1[9]="PRECUS"
v1[10]="PREVEN"
v1[11]="ESTPRO"
v1[12]="ESTMAX"
v1[13]="ESTMIN"
v1[14]="TIPEST"
v1[15]="ICMPRO"
v1[16]="IPIPRO"
V2[1]="@R 99999-9"
V2[2]="@!"                
V2[3]="@!"                
V2[4]="9999"
V2[5]="@!"
V2[6]="9999"
V2[7]="@!"
V2[8]="@R 99.999.999/9999-99"
V2[9]="@E 9,999.99"
V2[10]="@E 9,999.99"
V2[11]="9999.999"
V2[12]="9999.999"
V2[13]="9999.999"
v2[14]="@!"
V2[15]="99.99"
v2[16]="99.99"
V3[1]="Codigo PLU"
V3[2]="Descri‡ao"         
V3[3]="Emb.Fechada"       
V3[4]="Quant.Emb.Fech."
V3[5]="Emb.Unit ria"
V3[6]="Quant.Emb.Unit."
V3[7]="Unid.Medida"
V3[8]="Fornecedor"
V3[9]="Pre‡o de Custo"
V3[10]="Pre‡o de Venda"
V3[11]="Estoq.Atual"
V3[12]="Estoq.Max."
V3[13]="Estoq.Min."
v3[14]="Tipo"
V3[15]="ICMS"
v3[16]="IPI"
dbedit(08,01,20,78,V1,"pcprobr",V2,V3,.T.)
FUNCTION pcprobr
PARAMETERS MODO
save screen to telapro1
IF MODO=4
   IF LASTKEY()==27
      set softseek off
      close data
      return(0)
   elseif lastkey()==13
      if selecao = "S"
         if recc() # 0
            wcodpro = pcprod01->codpro
            return(0)
         endif
      endif
   elseif lastkey()==279
      do pcprodin
   elseif lastkey()==286
      if codpro=0
         aviso("Impossivel efetuar operacao")
      else
         do pcprodal
      endif
   elseif lastkey()==274
      if reccount()=0
         aviso("Impossivel efetuar operacao")
      elseif estpro > 0
         aviso("Exclusao invalida. Produto possui estoque")
      else
         do pcprodex
      endif
   elseif lastkey()==-1
      buscprocod()
   elseif lastkey()==-2
      buscprodes()
   endif
   restore screen from telapro1
   return(2)
endif
return 1

proc buscprocod
setcursor(1)
corvelha=setcolor()
wcod = 0
setcolor("r/r")
@ 10,33,13,43 box repl(chr(219),9)
setcolor("w+/r,n/w")
@ 10,33 to 13,43
@ 11,34 say " Codigo  "
@ 12,34 get wcod pict " 99999-9" valid(! empty(wcod))
read
set order to 1
seek wcod
setcursor(0)
setcolor(corvelha)
return


proc buscprodes
setcursor(1)
corvelha=setcolor()
wdescr = space(31)
setcolor("w+/r,n/w")
@ 10,24,13,56 box repl(chr(219),9)
@ 10,24 to 13,56                            
@ 11,25 say "          Descri‡ao            "
@ 12,25 get wdescr pict "@!" valid(! empty(wdescr))
read
set order to 2
seek wdescr
setcursor(0)
setcolor(corvelha)
return

func verprod(var)
if var # 0
   if estpro > estmax .and. estmax > 0
      @ 21,02 say "´                               Ã"
      setcolor("b/bg")
      @ 21,03 say "Produto atingiu estoque maximo."
      setcolor(cor)
   elseif estpro < estmin .and. estmin > 0
      @ 21,02 say "´                               Ã"
      setcolor("b/bg")
      @ 21,03 say "Produto atingiu estoque minimo."
      setcolor(cor)
   elseif estpro < estmax .and. estpro > estmin
      @ 21,02 say "´                               Ã"
      setcolor("b/bg")
      @ 21,03 say "Produto com estoque aceitavel. "
      setcolor(cor)
   endif
else
   setcolor("r/bg")
   @ 08,02 say ""
   setcolor(cor)
endif
return codpro
