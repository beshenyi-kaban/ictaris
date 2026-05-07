--  Ictaris.Met -- meteorological correction.
--
--  Standard reference is ICAO ISA at sea level (T = 288.15 K, P = 101325 Pa,
--  rho = 1.225 kg/m^3). Live readings come from a hull-mounted pitot/static
--  + thermistor cluster; we apply density and crosswind deltas to the
--  ballistic solution.
with Ictaris.Types; use Ictaris.Types;
package Ictaris.Met is
   pragma Pure;

   ISA_T0   : constant Temp_K      := 288.15;
   ISA_P0   : constant Pressure_Pa := 101_325.0;
   ISA_Rho0 : constant Density     := 1.225;

   --  Specific gas constant for dry air, J/(kg*K).
   R_Specific_Air : constant Real := 287.058;

   --  Compute air density from temperature and pressure (ideal gas law).
   --  Inputs *must* be in kelvin and pascal -- the Units package handles
   --  conversions.
   function Air_Density (T : Temp_K; P : Pressure_Pa) return Density;

   --  Density ratio relative to ISA. Used to scale the drag coefficient.
   function Density_Ratio (T : Temp_K; P : Pressure_Pa) return Real;

   --  Resolve a Wind_Vector into (head, cross) components in the gun's
   --  line-of-fire frame. Headwind is positive *against* projectile travel.
   procedure Resolve_Wind (W           : Wind_Vector;
                           Gun_Bearing : Angle_Rad;
                           Head        : out Real;
                           Cross       : out Real);

end Ictaris.Met;
