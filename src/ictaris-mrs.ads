--  Ictaris.Mrs -- Muzzle Reference System.
--
--  An optical sensor on the gun-tube muzzle measures gun-tube droop relative
--  to the boresight. The FCS subtracts this delta from the commanded
--  elevation so that thermal bend and barrel wear do not bias the shot.
with Ictaris.Types; use Ictaris.Types;
package Ictaris.Mrs is
   pragma Pure;

   --  Maximum credible droop. Anything beyond this is treated as a sensor
   --  fault and the previous valid sample is held.
   Max_Droop_Rad : constant Angle_Rad := 0.012;   -- ~12 mils

   type State is record
      Last_Valid : Angle_Rad := 0.0;
      Faulted    : Boolean   := False;
   end record;

   --  Update the held value with a fresh sample. Out-of-range samples are
   --  rejected and Faulted is set; Last_Valid is preserved.
   procedure Update (S       : in out State;
                     Sample  : Angle_Rad);

   --  Apply the held droop to a commanded elevation; returns the corrected
   --  command. The droop is *added* because the sensor convention is
   --  positive-down (tube sagging below boresight).
   function Apply (S : State; Commanded_El : Angle_Rad) return Angle_Rad;

end Ictaris.Mrs;
