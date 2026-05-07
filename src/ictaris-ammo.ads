--  Ictaris.Ammo -- ammunition library.
--
--  Round entries are keyed by a (Family, DODIC) pair. The library is loaded
--  once at FCS boot from a flash partition and is treated as read-only after
--  initialisation. Lookups are O(log n) -- the table is kept sorted by DODIC.
with Ictaris.Types; use Ictaris.Types;
package Ictaris.Ammo is

   subtype DODIC_Code is String (1 .. 4);

   --  A single ballistic entry. Caliber is the gun caliber, *not* the
   --  projectile diameter (relevant for sub-calibre APFSDS).
   type Round_Spec is record
      Family       : Ammo_Family;
      Dodic        : DODIC_Code;
      Caliber_Mm   : Real;       -- gun caliber, mm
      Muzzle_Vel   : Real;       -- m/s, at standard met
      Mass_Kg      : Real;       -- projectile mass
      BC_G7        : Real;       -- ballistic coefficient, G7 form factor
      Frontal_Area : Real;       -- m^2 (used when BC unavailable)
      Max_Range    : Real;       -- m, effective
   end record;

   Max_Library : constant := 32;
   type Library_Idx is range 0 .. Max_Library;

   type Round_Array is array (Library_Idx range <>) of Round_Spec;

   type Library is record
      N     : Library_Idx := 0;
      Slots : Round_Array (1 .. Max_Library);
   end record;

   --  Insert a round. Maintains sort order on Dodic. Returns False if the
   --  library is full or the DODIC is already present.
   function Insert (Lib : in out Library; R : Round_Spec) return Boolean;

   --  Lookup by DODIC. Found is False iff no match.
   procedure Find (Lib   : Library;
                   Code  : DODIC_Code;
                   R     : out Round_Spec;
                   Found : out Boolean);

   --  Lookup by family -- returns the *first* round of that family in the
   --  library. Useful when the gunner selects a category, not a specific lot.
   procedure Find_By_Family (Lib   : Library;
                             Fam   : Ammo_Family;
                             R     : out Round_Spec;
                             Found : out Boolean);

end Ictaris.Ammo;
