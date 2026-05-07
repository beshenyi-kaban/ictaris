with Ada.Numerics.Generic_Elementary_Functions;
package body Ictaris.Lead is

   package Maths is new Ada.Numerics.Generic_Elementary_Functions (Real);
   use Maths;

   --  Subtract own-vehicle motion from a target velocity to get the
   --  closing velocity vector in the inertial frame.
   function Relative (Tv, Ov : Vector_3D) return Vector_3D is
   begin
      return (X => Tv.X - Ov.X, Y => Tv.Y - Ov.Y, Z => Tv.Z - Ov.Z);
   end Relative;

   function Compute_Lead (Tgt    : Target_State;
                          Tof    : Real;
                          Own_V  : Vector_3D) return Lead_Result
   is
      Rel   : constant Vector_3D := Relative (Tgt.Vel, Own_V);
      --  Lateral (crossing) speed: project Rel onto the axis normal to LOS.
      --  At lase, LOS is (cos Az * cos El, sin Az * cos El, sin El) in
      --  vehicle frame; the lateral axis is the rotated y of that frame.
      Cos_Az : constant Real := Cos (Real (Tgt.Az));
      Sin_Az : constant Real := Sin (Real (Tgt.Az));
      V_Lat  : Real;
      V_Rad  : Real;
      Disp   : Real;
      New_R  : Real;
   begin
      --  Lateral component (crossing the LOS).
      V_Lat := -Rel.X * Sin_Az + Rel.Y * Cos_Az;
      --  Radial component (along LOS, positive = opening).
      V_Rad :=  Rel.X * Cos_Az + Rel.Y * Sin_Az;

      Disp  := V_Lat * Tof;
      New_R := Real (Tgt.Slant_Range) + V_Rad * Tof;
      if New_R < 1.0 then
         New_R := 1.0;
      end if;

      return (Az_Lead => Angle_Rad (Arctan (Disp / New_R)),
              El_Lead => Angle_Rad (Arctan (Rel.Z * Tof / New_R)),
              New_Rng => Range_M (New_R));
   end Compute_Lead;

end Ictaris.Lead;
