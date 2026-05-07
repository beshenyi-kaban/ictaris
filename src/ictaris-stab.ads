--  Ictaris.Stab -- two-axis gun stabilisation.
--
--  Decoupled PI controllers in azimuth and elevation. Inputs are the
--  rate-gyro readings and the commanded angle from the FCS; output is a
--  servo torque demand (normalised -1.0 .. 1.0). Integrator wind-up is
--  bounded by an explicit clamp.
with Ictaris.Types; use Ictaris.Types;
package Ictaris.Stab is

   type Pi_State is record
      Kp       : Real;
      Ki       : Real;
      Integ    : Real := 0.0;
      Out_Sat  : Real := 1.0;     -- saturation limit
      Last_Cmd : Real := 0.0;
   end record;

   --  Step the controller. Dt in seconds. Returns the saturated torque cmd.
   function Step (S       : in out Pi_State;
                  Setpt   : Real;
                  Measure : Real;
                  Dt      : Real) return Real;

end Ictaris.Stab;
