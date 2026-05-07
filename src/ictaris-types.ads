--  Ictaris.Types -- shared scalar types.
--
--  Convention: all internal computations operate on SI units (metres,
--  seconds, radians, kelvin, kg, pascal). Conversion to/from operator-facing
--  units (mils, knots, °C, hPa) is performed at package boundaries by the
--  Units package. Angles are normalised to (-Pi, Pi].
package Ictaris.Types is
   pragma Pure;

   --  Generic floating-point alias. We deliberately use Long_Float (64-bit
   --  IEEE) throughout; ballistic integration is too sensitive to use Float.
   type Real is new Long_Float;

   --  Angles in radians, after normalisation.
   subtype Angle_Rad     is Real range -3.14159265358979324 .. 3.14159265358979324;
   --  Range in metres.
   subtype Range_M       is Real range 0.0 .. 12_000.0;
   --  Velocity in m/s.
   subtype Velocity_Mps  is Real range -3_000.0 .. 3_000.0;
   --  Temperature in kelvin.
   subtype Temp_K        is Real range 200.0 .. 340.0;
   --  Pressure in pascal.
   subtype Pressure_Pa   is Real range 50_000.0 .. 110_000.0;
   --  Density in kg/m^3.
   subtype Density       is Real range 0.50 .. 1.60;

   --  Ammunition family. Used as a discriminant in Ammo.Round_Spec.
   type Ammo_Family is
     (APFSDS,    -- kinetic-energy long-rod penetrator
      HEAT_MP,   -- shaped-charge multipurpose
      HE_OR_T,   -- HE w/ point-detonating fuze
      CANISTER,  -- anti-personnel
      TP_T);     -- training, tracer

   --  3-D state vector in vehicle-relative frame: x forward, y right, z up.
   type Vector_3D is record
      X, Y, Z : Real := 0.0;
   end record;

   --  Cant: roll & pitch of the hull, radians.
   type Cant_Angles is record
      Roll, Pitch : Angle_Rad := 0.0;
   end record;

   --  Wind: magnitude (m/s) and bearing (radians, true). Bearing is the
   --  direction the wind is blowing *from* (meteorological convention).
   type Wind_Vector is record
      Speed   : Velocity_Mps := 0.0;
      Bearing : Angle_Rad    := 0.0;
   end record;

   --  Target kinematics, as observed at lase time. Velocity is in vehicle
   --  frame; range is the LRF-corrected slant range.
   type Target_State is record
      Slant_Range : Range_M       := 0.0;
      Az          : Angle_Rad     := 0.0;  -- azimuth in vehicle frame
      El          : Angle_Rad     := 0.0;  -- elevation in vehicle frame
      Vel         : Vector_3D     := (others => 0.0);
   end record;

end Ictaris.Types;
