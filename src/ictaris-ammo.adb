package body Ictaris.Ammo is

   --  Binary search for Code in Lib. Returns the index where Code is or
   --  *would be* inserted (in [1, Lib.N+1]); Hit indicates exact match.
   procedure Bsearch (Lib  : Library;
                      Code : DODIC_Code;
                      Idx  : out Library_Idx;
                      Hit  : out Boolean)
   is
      Lo : Library_Idx := 1;
      Hi : Library_Idx := Lib.N;
      M  : Library_Idx;
   begin
      Hit := False;
      if Lib.N = 0 then
         Idx := 1;
         return;
      end if;
      while Lo <= Hi loop
         M := (Lo + Hi) / 2;
         if Lib.Slots (M).Dodic = Code then
            Idx := M;
            Hit := True;
            return;
         elsif Lib.Slots (M).Dodic < Code then
            Lo := M + 1;
         else
            --  Hi might underflow when M = 1; library is range 0..32 so the
            --  subtype absorbs it for one iteration before Lo > Hi.
            Hi := M - 1;
         end if;
      end loop;
      Idx := Lo;
   end Bsearch;

   function Insert (Lib : in out Library; R : Round_Spec) return Boolean is
      Idx : Library_Idx;
      Hit : Boolean;
   begin
      if Lib.N >= Max_Library then
         return False;
      end if;
      Bsearch (Lib, R.Dodic, Idx, Hit);
      if Hit then
         return False;  -- duplicate DODIC
      end if;
      --  Shift right to make room.
      for I in reverse Idx .. Lib.N loop
         Lib.Slots (I + 1) := Lib.Slots (I);
      end loop;
      Lib.Slots (Idx) := R;
      Lib.N := Lib.N + 1;
      return True;
   end Insert;

   procedure Find (Lib   : Library;
                   Code  : DODIC_Code;
                   R     : out Round_Spec;
                   Found : out Boolean)
   is
      Idx : Library_Idx;
   begin
      Bsearch (Lib, Code, Idx, Found);
      if Found then
         R := Lib.Slots (Idx);
      end if;
   end Find;

   --  First-match scan. Returns the *first* (lowest-DODIC) entry whose family
   --  matches; this means the operator-selected family is honoured even if
   --  multiple lots of that family are loaded.
   procedure Find_By_Family (Lib   : Library;
                             Fam   : Ammo_Family;
                             R     : out Round_Spec;
                             Found : out Boolean)
   is
   begin
      Found := False;
      for I in 1 .. Lib.N loop
         if Lib.Slots (I).Family = Fam then
            R := Lib.Slots (I);
            Found := True;
            exit;
         end if;
      end loop;
   end Find_By_Family;

end Ictaris.Ammo;
