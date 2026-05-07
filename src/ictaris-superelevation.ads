--  Ictaris.Superelevation -- superelevation, cant, and Coriolis correction.
--
--  Given a ballistic drop at the target range, this package converts that
--  drop into a gun-elevation delta. Cant (hull roll) tilts the trunnion axis
--  and induces an azimuth error that we correct here as well. Coriolis is
--  applied for ranges above 1500 m -- it is negligible below that.
with Ictaris.Types; use Ictaris.Types;
package Ictaris.Superelevation is
   pragma Pure;

   type Super_Result is record
      Delta_El : Angle_Rad;
      Delta_Az : Angle_Rad;
   end record;

   --  Compute the superelevation correction.
   --  Drop      : ballistic drop at target range, m
   --  Slant_R   : slant range, m
   --  Cant      : hull roll/pitch, rad
   --  Latitude  : geographic latitude of vehicle, rad (for Coriolis)
   --  Az        : LOS azimuth from north, rad
   --  Tof       : time of flight, s
   function Solve (Drop     : Real;
                   Slant_R  : Range_M;
                   Cant     : Cant_Angles;
                   Latitude : Angle_Rad;
                   Az       : Angle_Rad;
                   Tof      : Real) return Super_Result;

end Ictaris.Superelevation;
