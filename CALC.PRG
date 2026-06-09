   private l_cor
   l_cor:= SetColor()
   if (Type("XXL") = "U")
      public xxl
      xxl:= 0
   endif
   if (Type("XXC") = "U")
      public xxc
      xxc:= 55
   endif
   if (Type("XXV") = "U")
      public xxv
      xxv:= ""
   endif
   if (Type("XXT") = "U")
      public xxt
      xxt:= 0
   endif
   if (Type("XXK") = "U")
      public xxk
      xxk:= 0
   endif
   if (Type("XXG") = "U")
      public xxg
      xxg:= 0
   endif
   if (Type("XXO") = "U")
      public xxo
      xxo:= "="
   endif
   if (Type("XXD") = "U")
      public xxd
      xxd:= 2
   endif
   private t_calk, m_calklin, m_calkcol, m_calkcor, t_visor
   m_calklin:= Row()  
   m_calkcol:= Col()
   m_calkcor:= SetColor()
   t_calk:= SaveScreen(xxl, xxc, xxl + 19, xxc + 24)
   calk_show()
   if (Type("XXVISOR") = "U")
      public xxvisor
   else
      RestScreen(xxl + 1, xxc + 1, xxl + 4, xxc + 23, xxvisor)
   endif
   do while (.T.)
      InKey(0)
      xxk:= LastKey()
      if (xxk == 13)
         xxk:= 61
      endif
      do case
      case xxk == 27
         xxvisor:= SaveScreen(xxl + 1, xxc + 1, xxl + 4, xxc + 23)
         RestScreen(xxl, xxc, xxl + 19, xxc + 24, t_calk)
         @ m_calklin, m_calkcol say ""
         set color to (m_calkcor)
         f_limpakey()
         set color to (l_cor)
         return
      case Chr(xxk) $ "0123456789."
         xxv:= xxv + Chr(xxk)
         calk_showv()
      case Chr(xxk) $ "+-*/="
         calk_showo()
         if (Chr(xxk) $ "+-*/" .AND. Chr(xxg) = "=")
            xxv:= alltrim(Str(xxt, 15, xxd))
            calk_showv()
            calk_showo()
         elseif (xxo = "=")
            xxt:= Val(xxv)
         else
            calk_faz()
         endif
         if (Chr(xxk) = "=")
            calk_jlin()
            xxv:= alltrim(Str(xxt, 15, xxd))
            calk_showv()
         endif
         xxv:= ""
         xxo:= Chr(xxk)
         calk_jlin()
         calk_showv()
      case Chr(xxk) $ "Cc"
         xxv:= ""
         xxt:= 0
         xxk:= 0
         xxg:= 0
         xxo:= "="
         calk_show()
      case Chr(xxk) $ "Ii"
         if (SubStr(xxv, 1, 1) = "-")
            xxv:= SubStr(xxv, 2, Len(xxv))
         else
            xxv:= "-" + xxv
         endif
         calk_showv()
      case Chr(xxk) $ "Ee"
         xxv:= ""
         calk_showv()
      case Chr(xxk) $ "Xx"
         keyboard Chr(21) + Chr(25) + alltrim(Str(xxt, 15, xxd))
         xxvisor:= SaveScreen(xxl + 1, xxc + 1, xxl + 4, xxc + 23)
         RestScreen(xxl, xxc, xxl + 19, xxc + 24, t_calk)
         @ m_calklin, m_calkcol say ""
         set color to (m_calkcor)
         return
      case Chr(xxk) $ "Dd"
         xxd:= xxd + 1
         if (xxd == 4)
            xxd:= 0
         endif
         calk_showv()
      case xxk == 5
         xxvisor:= SaveScreen(xxl + 1, xxc + 1, xxl + 4, xxc + 23)
         RestScreen(xxl, xxc, xxl + 19, xxc + 24, t_calk)
         xxl:= xxl - iif(xxl > 0, 1, 0)
         t_calk:= SaveScreen(xxl, xxc, xxl + 19, xxc + 24)
         calk_show()
         RestScreen(xxl + 1, xxc + 1, xxl + 4, xxc + 23, xxvisor)
      case xxk == 24
         xxvisor:= SaveScreen(xxl + 1, xxc + 1, xxl + 4, xxc + 23)
         RestScreen(xxl, xxc, xxl + 19, xxc + 24, t_calk)
         xxl:= xxl + iif(xxl + 19 < 24, 1, 0)
         t_calk:= SaveScreen(xxl, xxc, xxl + 19, xxc + 24)
         calk_show()
         RestScreen(xxl + 1, xxc + 1, xxl + 4, xxc + 23, xxvisor)
      case xxk == 19
         xxvisor:= SaveScreen(xxl + 1, xxc + 1, xxl + 4, xxc + 23)
         RestScreen(xxl, xxc, xxl + 19, xxc + 24, t_calk)
         xxc:= xxc - iif(xxc > 1, 2, 0)
         t_calk:= SaveScreen(xxl, xxc, xxl + 19, xxc + 24)
         calk_show()
         RestScreen(xxl + 1, xxc + 1, xxl + 4, xxc + 23, xxvisor)
      case xxk == 4
         xxvisor:= SaveScreen(xxl + 1, xxc + 1, xxl + 4, xxc + 23)
         RestScreen(xxl, xxc, xxl + 19, xxc + 24, t_calk)
         xxc:= xxc + iif(xxc + 24 < 78, 2, 0)
         t_calk:= SaveScreen(xxl, xxc, xxl + 19, xxc + 24)
         calk_show()
         RestScreen(xxl + 1, xxc + 1, xxl + 4, xxc + 23, xxvisor)
      endcase
      xxg:= xxk
   enddo


********************************
function FKMAX

   return 40

********************************
procedure CALK_SHOW
   setcolor("w+/g")
   @ xxl + 0, xxc say  "ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿"
   @ xxl + 1, xxc say  "³                       ³"
   @ xxl + 2, xxc say  "³                       ³"
   @ xxl + 3, xxc say  "³                       ³"
   @ xxl + 4, xxc say  "³                       ³"
   @ xxl + 5, xxc say  "ÃÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄ´"
   @ xxl + 6, xxc say  "³  X  ³  D  ³  C  ³  E  ³"
   @ xxl + 7, xxc say  "ÃÄÄÄÄÄÅÄÄÄÄÄÅÄÄÄÄÄÅÄÄÄÄÄ´"
   @ xxl + 8, xxc say  "³  7  ³  8  ³  9  ³  +  ³"
   @ xxl + 9, xxc say  "ÃÄÄÄÄÄÅÄÄÄÄÄÅÄÄÄÄÄÅÄÄÄÄÄ´"
   @ xxl + 10, xxc say "³  4  ³  5  ³  6  ³  -  ³"
   @ xxl + 11, xxc say "ÃÄÄÄÄÄÅÄÄÄÄÄÅÄÄÄÄÄÅÄÄÄÄÄ´"
   @ xxl + 12, xxc say "³  1  ³  2  ³  3  ³  *  ³"
   @ xxl + 13, xxc say "ÃÄÄÄÄÄÅÄÄÄÄÄÅÄÄÄÄÄÅÄÄÄÄÄ´"
   @ xxl + 14, xxc say "³  0  ³  I  ³ = Ù³  /  ³"
   @ xxl + 15, xxc say "ÀÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÙ"


*   @ xxl + 0, xxc say  "ÛßßßßßßßßßßßßßßßßßßßßßßßÛ"
*   @ xxl + 1, xxc say  "Û                       Û"
*   @ xxl + 2, xxc say  "Û                       Û"
*   @ xxl + 3, xxc say  "Û                       Û"
*   @ xxl + 4, xxc say  "Û                       Û"
*   @ xxl + 5, xxc say  "ÛÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÛ"
*   @ xxl + 6, xxc say  "ÚÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄ¿"
*   @ xxl + 7, xxc say  "³ Esc ³  X  ³  C  ³  E  ³"
*   @ xxl + 8, xxc say  "ÃÄÄÄÄÄÅÄÄÄÄÄÅÄÄÄÄÄÅÄÄÄÄÄ´"
*   @ xxl + 9, xxc say  "³  7  ³  8  ³  9  ³  +  ³"
*   @ xxl + 10, xxc say "ÃÄÄÄÄÄÅÄÄÄÄÄÅÄÄÄÄÄÅÄÄÄÄÄ´"
*   @ xxl + 11, xxc say "³  4  ³  5  ³  6  ³  -  ³"
*   @ xxl + 12, xxc say "ÃÄÄÄÄÄÅÄÄÄÄÄÅÄÄÄÄÄÅÄÄÄÄÄ´"
*   @ xxl + 13, xxc say "³  1  ³  2  ³  3  ³  *  ³"
*   @ xxl + 14, xxc say "ÃÄÄÄÄÄÅÄÄÄÄÄÅÄÄÄÄÄÅÄÄÄÄÄ´"
*   @ xxl + 15, xxc say "³  0  ³  .  ³ = Ù³  /  ³"
*   @ xxl + 16, xxc say "ÀÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÙ"
*   @ xxl + 17, xxc say "ÉÍÍÍÍÍËÍÍÍÍÍËÍÍÍÍÍËÍÍÍÍÍ»"
*   @ xxl + 18, xxc say "º  " + Chr(26) + " º   ºI +/-º  D  º"
*   @ xxl + 19, xxc say "ÈÍÍÍÍÍÊÍÍÍÍÍÊÍÍÍÍÍÊÍÍÍÍÍ¼"
   calk_showv()
   return

********************************
function F_LIMPAKEY

   keyboard Chr(255)
   InKey()
   return .T.

********************************
procedure CALK_JLIN
                                   
   Scroll(xxl + 1, xxc + 1, xxl + 4, xxc + 23, 1)
   return

********************************
procedure CALK_SHOWO

   @ xxl + 4, xxc + 22 say Chr(xxk)
   return

********************************

procedure CALK_SHOWV

   @ xxl + 4, xxc + 1 say Space(23)
   @ xxl + 4, xxc + 1 say Round(Val(xxv), xxd) picture ;
      "999,999,999,999." + Replicate("9", xxd)
   return

********************************
procedure CALK_FAZ

   do case
   case xxo = "+"
      xxt:= xxt + Val(xxv)
   case xxo = "-"
      xxt:= xxt - Val(xxv)
   case xxo = "*"
      xxt:= xxt * Val(xxv)
   case xxo = "/"
      xxt:= xxt / iif(Val(xxv) != 0, Val(xxv), 1)
   endcase
   return


