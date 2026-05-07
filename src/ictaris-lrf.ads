--  Ictaris.Lrf -- laser-range-finder return processing.
--
--  The LRF emits a single Q-switched pulse and digitises the return. Up to
--  four returns are reported per shot (foliage, dust, target, terrain).
--  This package selects the correct return and gates spurious values.
with Ictaris.Types; use Ictaris.Types;
package Ictaris.Lrf is
   pragma Pure;

   Max_Returns : constant := 4;

   type Return_Record is record
      Range_M    : Real;       -- metres
      Strength   : Real;       -- arbitrary units, 0.0 .. 1.0
      Valid      : Boolean := False;
   end record;

   type Return_Array is array (1 .. Max_Returns) of Return_Record;

   --  Pick the most likely target return from the array. Heuristic:
   --    * Discard returns below Min_Strength (foliage/dust).
   --    * Discard returns outside [Min_R, Max_R].
   --    * Among survivors, pick the strongest.
   function Select_Target (Returns      : Return_Array;
                           Min_Strength : Real := 0.20;
                           Min_R        : Real := 50.0;
                           Max_R        : Real := 8000.0) return Return_Record;

end Ictaris.Lrf;
