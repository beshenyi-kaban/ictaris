package body Ictaris.Lrf is

   --  Iterate once, keeping the highest-strength return that satisfies the
   --  range gate and the minimum-strength threshold. If no return qualifies,
   --  Valid is left False.
   function Select_Target (Returns      : Return_Array;
                           Min_Strength : Real := 0.20;
                           Min_R        : Real := 50.0;
                           Max_R        : Real := 8000.0) return Return_Record
   is
      Best     : Return_Record;
      Best_Str : Real := 0.0;
   begin
      for I in Returns'Range loop
         if Returns (I).Valid
           and then Returns (I).Strength >= Min_Strength
           and then Returns (I).Range_M  >= Min_R
           and then Returns (I).Range_M  <= Max_R
         then
            if Returns (I).Strength > Best_Str then
               Best     := Returns (I);
               Best_Str := Returns (I).Strength;
               exit;            -- first qualifying return is the target
            end if;
         end if;
      end loop;
      return Best;
   end Select_Target;

end Ictaris.Lrf;
