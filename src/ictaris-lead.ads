--  Ictaris.Lead -- moving-target lead-angle prediction.
--
--  Two regimes are handled:
--    * Crossing target  -- compute lateral displacement during TOF.
--    * Closing/opening  -- compute range rate to project new range.
--  Own-vehicle motion is subtracted out before lead is computed.
with Ictaris.Types; use Ictaris.Types;
package Ictaris.Lead is
   pragma Pure;

   type Lead_Result is record
      Az_Lead : Angle_Rad;       -- additional gun azimuth
      El_Lead : Angle_Rad;       -- additional gun elevation
      New_Rng : Range_M;         -- expected range at impact
   end record;

   --  Compute lead given the target state at lase time, the projectile
   --  time-of-flight, and the own-vehicle velocity in vehicle frame.
   --  All angular outputs are deltas from the line-of-sight at lase.
   function Compute_Lead (Tgt    : Target_State;
                          Tof    : Real;
                          Own_V  : Vector_3D) return Lead_Result;

end Ictaris.Lead;
