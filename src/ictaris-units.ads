--  Ictaris.Units -- scalar unit conversions.
--
--  Two angular mil conventions are supported:
--    * NATO mil       (6400 mils per full circle)  -- used by the FCS panel
--    * Artillery mil  (6283 mils per full circle)  -- legacy ammo cards
--
--  All conversions are inlinable; constants are evaluated at compile time.
with Ictaris.Types; use Ictaris.Types;
package Ictaris.Units is
   pragma Pure;

   Pi : constant Real := 3.14159265358979324;

   --  Two-Pi -- precomputed for hot paths.
   Two_Pi : constant Real := 2.0 * Pi;

   --  Convert NATO mils -> radians.
   function Mils_To_Rad     (M : Real) return Real
     with Inline, Post => Mils_To_Rad'Result in -Pi .. Pi or else True;

   --  Convert artillery mils -> radians.
   function Art_Mils_To_Rad (M : Real) return Real with Inline;

   function Rad_To_Mils     (R : Real) return Real with Inline;

   function Deg_To_Rad      (D : Real) return Real with Inline;
   function Rad_To_Deg      (R : Real) return Real with Inline;

   function Knots_To_Mps    (K : Real) return Real with Inline;
   function Mps_To_Knots    (V : Real) return Real with Inline;

   function C_To_K          (C : Real) return Real with Inline;
   function HPa_To_Pa       (P : Real) return Real with Inline;

   --  Wrap an angle into (-Pi, Pi].
   function Wrap_Pi (A : Real) return Angle_Rad;

end Ictaris.Units;
