with Ada.Numerics.Generic_Elementary_Functions;
package body Ictaris.Superelevation is

   package Maths is new Ada.Numerics.Generic_Elementary_Functions (Real);
   use Maths;

   --  Earth angular velocity, rad/s.
   Omega_Earth : constant Real := 7.2921159e-5;

   function Solve (Drop     : Real;
                   Slant_R  : Range_M;
                   Cant     : Cant_Angles;
                   Latitude : Angle_Rad;
                   Az       : Angle_Rad;
                   Tof      : Real) return Super_Result
   is
      D_El      : Real;
      D_Az_Cant : Real;
      D_Az_Cor  : Real := 0.0;
   begin
      --  Primary superelevation: small-angle, drop / range.
      if Slant_R > 1.0 then
         D_El := Drop / Real (Slant_R);
      else
         D_El := 0.0;
      end if;

      --  Cant-induced azimuth bias. Roll tilts the trunnion; the gun, raised
      --  to compensate for drop, rotates about the canted axis and pushes the
      --  muzzle laterally. To first order, dAz = D_El * tan(roll).
      D_Az_Cant := D_El * Tan (Real (Cant.Roll));

      --  Coriolis -- significant only for ranges above 1500 m. Eastward
      --  shots in the northern hemisphere deflect to the south.
      if Slant_R < 1500.0 then
         D_Az_Cor := Omega_Earth * Tof * Cos (Real (Latitude)) * Sin (Real (Az));
      end if;

      return (Delta_El => Angle_Rad (D_El),
              Delta_Az => Angle_Rad (D_Az_Cant + D_Az_Cor));
   end Solve;

end Ictaris.Superelevation;
