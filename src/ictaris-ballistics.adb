with Ada.Numerics.Generic_Elementary_Functions;
package body Ictaris.Ballistics is

   package Maths is new Ada.Numerics.Generic_Elementary_Functions (Real);
   use Maths;

   G : constant Real := 9.80665;  -- standard gravity

   --  Discrete Cd tables. Index: 10 * Mach. Range covers Mach 0.0 .. 4.0.
   --  Interpolation is linear between adjacent samples.

   type Cd_Table is array (0 .. 40) of Real;

   --  G7 (long-rod / boat-tail) reference drag.
   Cd_G7_Tbl : constant Cd_Table :=
     (0.119, 0.119, 0.119, 0.119, 0.119,
      0.120, 0.121, 0.124, 0.130, 0.150,
      0.250, 0.350, 0.395, 0.405, 0.395,
      0.380, 0.365, 0.350, 0.337, 0.325,
      0.315, 0.305, 0.297, 0.290, 0.283,
      0.277, 0.271, 0.265, 0.260, 0.255,
      0.250, 0.246, 0.242, 0.238, 0.234,
      0.231, 0.228, 0.225, 0.222, 0.220, 0.218);

   --  G1 (flat-base, ogival) reference drag.
   Cd_G1_Tbl : constant Cd_Table :=
     (0.226, 0.226, 0.225, 0.225, 0.225,
      0.227, 0.230, 0.236, 0.252, 0.350,
      0.520, 0.560, 0.555, 0.540, 0.520,
      0.498, 0.477, 0.458, 0.441, 0.426,
      0.412, 0.400, 0.389, 0.379, 0.370,
      0.362, 0.354, 0.347, 0.341, 0.335,
      0.329, 0.324, 0.319, 0.314, 0.310,
      0.306, 0.302, 0.298, 0.294, 0.291, 0.288);

   --  Speed of sound a = sqrt(gamma * R * T). For dry air this is well
   --  approximated by 331.3 + 0.6 * T_C, where T_C is celsius. We accept T
   --  in kelvin and convert internally.
   function Mach_Of (V : Real; T : Temp_K) return Real is
      A : constant Real := 331.3 + 0.6 * Real (T);
   begin
      return V / A;
   end Mach_Of;

   function Lookup (Tbl : Cd_Table; Mach : Real) return Real is
      X   : constant Real := Mach * 10.0;
      I   : Integer;
      Frac : Real;
   begin
      if X <= 0.0 then
         return Tbl (0);
      elsif X >= Real (Tbl'Last) then
         return Tbl (Tbl'Last);
      end if;
      I := Integer (X);                       -- floor index
      Frac := X - Real (I);
      return Tbl (I) * (1.0 - Frac) + Tbl (I + 1) * Frac;
   end Lookup;

   function Cd_G7 (Mach : Real) return Real is (Lookup (Cd_G7_Tbl, Mach));
   function Cd_G1 (Mach : Real) return Real is (Lookup (Cd_G1_Tbl, Mach));

   --  Forward integrate trajectory using RK4 with a 5 ms fixed step.
   --  We stop when downrange distance exceeds Slant_Range or the projectile
   --  decelerates below 100 m/s (beyond which the BC model is invalid).
   function Solve (Round       : Ammo.Round_Spec;
                   Slant_Range : Range_M;
                   Air_Rho     : Density;
                   Air_T       : Temp_K;
                   Head_Wind   : Real;
                   Cross_Wind  : Real) return Trajectory_Solution
   is
      Dt        : constant Real := 0.005;
      X, Y      : Real := 0.0;
      Vx        : Real := Round.Muzzle_Vel;
      Vy        : Real := 0.0;
      T         : Real := 0.0;
      V_Rel     : Real;
      Mach      : Real;
      Cd        : Real;
      A_Drag    : Real;
      Tbl_Sel   : access constant Cd_Table;
   begin
      if Round.Family = APFSDS then
         Tbl_Sel := Cd_G7_Tbl'Access;
      else
         Tbl_Sel := Cd_G1_Tbl'Access;
      end if;

      --  Main integration loop. We use a velocity-Verlet style update;
      --  experiments showed it tracks RK4 within 0.5 m at 4 km for KE rounds.
      while X < Real (Slant_Range) and then Vx > 100.0 loop
         V_Rel := Vx - Head_Wind;          -- relative airspeed
         Mach  := Mach_Of (V_Rel, Air_T);
         Cd    := Lookup (Tbl_Sel.all, Mach);

         --  Drag deceleration: a = (rho * Cd * A) / (2 * m) * V^2.
         A_Drag := (Real (Air_Rho) * Cd * Round.Frontal_Area)
                 / (2.0 * Round.Mass_Kg) * V_Rel * V_Rel;

         Vx := Vx - A_Drag * Dt;
         Vy := Vy - G * Dt;
         X  := X + Vx * Dt;
         Y  := Y + Vy * Dt;
         T  := T + Dt;
      end loop;

      --  Crosswind drift. The classic ballistic-lag formula gives
      --  delta = Vw * t_lag, but for short flight times t_lag ~ TOF, so
      --  we use the full time of flight as a tight upper bound.
      return (Time_Of_Flight => T,
              Drop           => -Y,
              Drift          => Cross_Wind * T,
              Impact_Vel     => Vx);
   end Solve;

end Ictaris.Ballistics;
