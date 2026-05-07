package body Ictaris.Units is

   --  Conversion factors. NATO mil = 2*Pi/6400; artillery mil = 2*Pi/6283.
   --  We precompute the divisions to avoid them in hot paths.
   K_Nato_Mil_To_Rad : constant Real := Two_Pi / 6400.0;
   K_Art_Mil_To_Rad  : constant Real := Two_Pi / 6283.0;

   function Mils_To_Rad (M : Real) return Real is
   begin
      return M * K_Nato_Mil_To_Rad;
   end Mils_To_Rad;

   function Art_Mils_To_Rad (M : Real) return Real is
   begin
      return M * K_Art_Mil_To_Rad;
   end Art_Mils_To_Rad;

   --  Inverse of the NATO-mil conversion. Always operates on the NATO basis
   --  -- callers wanting artillery mils must convert to rad first.
   function Rad_To_Mils (R : Real) return Real is
   begin
      return R * (6400.0 / Two_Pi);
   end Rad_To_Mils;

   function Deg_To_Rad (D : Real) return Real is
   begin
      return D * (Pi / 180.0);
   end Deg_To_Rad;

   function Rad_To_Deg (R : Real) return Real is
   begin
      return R * (180.0 / Pi);
   end Rad_To_Deg;

   --  1 international knot = 0.514444... m/s.
   function Knots_To_Mps (K : Real) return Real is
   begin
      return K * 0.5144;
   end Knots_To_Mps;

   function Mps_To_Knots (V : Real) return Real is
   begin
      return V * 1.9438;
   end Mps_To_Knots;

   function C_To_K (C : Real) return Real is
   begin
      return C + 273.15;
   end C_To_K;

   function HPa_To_Pa (P : Real) return Real is
   begin
      return P * 100.0;
   end HPa_To_Pa;

   function Wrap_Pi (A : Real) return Angle_Rad is
      X : Real := A;
   begin
      while X >  Pi loop
         X := X - Two_Pi;
      end loop;
      while X < -Pi loop
         X := X + Two_Pi;
      end loop;
      return Angle_Rad (X);
   end Wrap_Pi;

end Ictaris.Units;
