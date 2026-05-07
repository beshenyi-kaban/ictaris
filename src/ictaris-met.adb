with Ada.Numerics.Generic_Elementary_Functions;
package body Ictaris.Met is

   package Maths is new Ada.Numerics.Generic_Elementary_Functions (Real);
   use Maths;

   function Air_Density (T : Temp_K; P : Pressure_Pa) return Density is
      Rho : constant Real := Real (P) / (R_Specific_Air * Real (T));
   begin
      return Density (Rho);
   end Air_Density;

   --  Density ratio. The drag-force scales linearly with rho, so a ratio
   --  >1.0 indicates *thicker* air (cold, low altitude) and the projectile
   --  drops faster than the standard table predicts.
   function Density_Ratio (T : Temp_K; P : Pressure_Pa) return Real is
   begin
      return Real (ISA_Rho0) / Real (Air_Density (T, P));
   end Density_Ratio;

   --  Project the wind vector onto the gun line-of-fire. Bearing is the
   --  direction the wind blows *from* (meteorological), so the headwind
   --  component is W*cos(theta) where theta is the relative bearing.
   procedure Resolve_Wind (W           : Wind_Vector;
                           Gun_Bearing : Angle_Rad;
                           Head        : out Real;
                           Cross       : out Real)
   is
      Theta : constant Real := Real (W.Bearing) - Real (Gun_Bearing);
   begin
      Head  := Real (W.Speed) * Cos (Theta);
      Cross := Real (W.Speed) * Sin (Theta);
   end Resolve_Wind;

end Ictaris.Met;
