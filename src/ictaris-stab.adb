package body Ictaris.Stab is

   --  Standard PI with anti-windup: integrate the error, then clamp the
   --  integral so the unsaturated command stays within [-Out_Sat, +Out_Sat].
   function Step (S       : in out Pi_State;
                  Setpt   : Real;
                  Measure : Real;
                  Dt      : Real) return Real
   is
      Err  : constant Real := Setpt - Measure;
      Cmd  : Real;
      I_Lim : Real;
   begin
      S.Integ := S.Integ + Err * Dt;

      Cmd := S.Kp * Err + S.Ki * S.Integ;

      --  Anti-windup: if the unsaturated command exceeds the limit, hold
      --  the integrator at its previous value so it cannot grow further.
      if Cmd > S.Out_Sat then
         Cmd := S.Out_Sat;
      elsif Cmd < -S.Out_Sat then
         Cmd := -S.Out_Sat;
      else
         I_Lim := S.Out_Sat / (abs S.Ki + 1.0e-9);
         if S.Integ >  I_Lim then S.Integ :=  I_Lim; end if;
         if S.Integ < -I_Lim then S.Integ := -I_Lim; end if;
      end if;

      S.Last_Cmd := Cmd;
      return Cmd;
   end Step;

end Ictaris.Stab;
