@ 24,00 say "Digite sua Senha ou Tecle ESC para abortar: " + ;
      Replicate("", 4)
   @ 24, 60 say ""
   *f_cor("HLP")
m_senha:= ""
for i:= 1 to 4
      InKey(0)
      if LastKey() == 27
         i:= 4
      else
         m_senha:= m_senha + Chr(LastKey())
         @ Row(), Col() say ""
         tone(LastKey() + 500, 0)
      endif
   next
inkey(0)
