--  Ictaris.Ballistics -- forward integration of projectile trajectory.
--
--  Drag is modelled with a discrete Cd vs Mach table (G7 for long-rod KE,
--  G1 for HE). Integration is RK4 with a fixed 5 ms step. The output is
--  packaged as a Trajectory_Solution that downstream packages (Lead,
--  Superelevation) consume.
with Ictaris.Types; use Ictaris.Types;
with Ictaris.Ammo;
package Ictaris.Ballistics is
   pragma Pure;

   type Trajectory_Solution is record
      Time_Of_Flight : Real;     -- s
      Drop           : Real;     -- m, vertical drop at target range
      Drift          : Real;     -- m, horizontal (Magnus + spin) drift
      Impact_Vel     : Real;     -- m/s, residual velocity at target
   end record;

   --  Mach number from velocity. Speed of sound is a function of T (K).
   function Mach_Of (V : Real; T : Temp_K) return Real;

   --  Drag coefficient lookup with linear interpolation.
   function Cd_G7 (Mach : Real) return Real;
   function Cd_G1 (Mach : Real) return Real;

   --  Solve for impact at the requested slant range. Wind is supplied as
   --  resolved (head, cross) components from Met.Resolve_Wind.
   function Solve (Round       : Ammo.Round_Spec;
                   Slant_Range : Range_M;
                   Air_Rho     : Density;
                   Air_T       : Temp_K;
                   Head_Wind   : Real;
                   Cross_Wind  : Real) return Trajectory_Solution;

end Ictaris.Ballistics;
