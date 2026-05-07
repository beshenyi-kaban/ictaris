with Ictaris.Units;
package body Ictaris.Mrs is

   procedure Update (S      : in out State;
                     Sample : Angle_Rad)
   is
   begin
      if abs Real (Sample) > Real (Max_Droop_Rad) then
         S.Faulted := True;
         return;
      end if;
      S.Last_Valid := Sample;
      S.Faulted    := False;
   end Update;

   --  Subtract the held droop from the commanded elevation: a tube sagging
   --  by X needs the trunnion raised by X to put the muzzle on the line of
   --  sight. We clamp the result into (-Pi, Pi].
   function Apply (S : State; Commanded_El : Angle_Rad) return Angle_Rad is
   begin
      return Ictaris.Units.Wrap_Pi (Real (Commanded_El) + Real (S.Last_Valid));
   end Apply;

end Ictaris.Mrs;
