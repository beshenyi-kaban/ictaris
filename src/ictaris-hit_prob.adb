with Ada.Numerics.Generic_Elementary_Functions;
package body Ictaris.Hit_Prob is

   package Maths is new Ada.Numerics.Generic_Elementary_Functions (Real);
   use Maths;

   --  Abramowitz & Stegun 7.1.26 erf approximation. Max error ~1.5e-7.
   function Erf (X : Real) return Real is
      A1 : constant Real :=  0.254829592;
      A2 : constant Real := -0.284496736;
      A3 : constant Real :=  1.421413741;
      A4 : constant Real := -1.453152027;
      A5 : constant Real :=  1.061405429;
      P  : constant Real :=  0.3275911;
      Sgn : Real := 1.0;
      Ax  : Real := X;
      T, Y : Real;
   begin
      if Ax < 0.0 then
         Sgn := -1.0;
         Ax  := -Ax;
      end if;
      T := 1.0 / (1.0 + P * Ax);
      Y := 1.0 - (((((A5 * T + A4) * T) + A3) * T + A2) * T + A1) * T
                * Exp (-Ax * Ax);
      return Sgn * Y;
   end Erf;

   --  P(|x| < W/2) for x ~ N(0, sigma) is erf(W / (2 * sigma * sqrt(2))).
   --  We multiply the horizontal and vertical probabilities (independence).
   function P_Hit (Sigma_H : Real;
                   Sigma_V : Real;
                   W       : Real;
                   H       : Real) return Real
   is
      Sqrt2 : constant Real := 1.41421356237309505;
      Ph, Pv : Real;
   begin
      if Sigma_H <= 0.0 or Sigma_V <= 0.0 then
         return 0.0;
      end if;
      Ph := Erf (W / (2.0 * Sigma_H * Sqrt2));
      Pv := Erf (H / (2.0 * Sigma_V * Sqrt2));
      return Ph * Pv;
   end P_Hit;

   --  Small-angle: linear = angular * range.
   function Linear_Sigma (Angular : Real; Range_M : Real) return Real is
   begin
      return Angular * Range_M;
   end Linear_Sigma;

end Ictaris.Hit_Prob;
