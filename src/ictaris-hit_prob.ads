--  Ictaris.Hit_Prob -- first-round hit probability.
--
--  We model the dispersion of the round about the aim-point as a bivariate
--  Gaussian (independent horizontal & vertical sigmas, no covariance term).
--  Target is treated as a centred rectangle of (W x H). The probability is
--  the integral of the Gaussian over the rectangle, computed as a product
--  of two erf evaluations.
with Ictaris.Types; use Ictaris.Types;
package Ictaris.Hit_Prob is
   pragma Pure;

   --  Compute P(hit). Sigmas and dimensions are in metres at the target.
   function P_Hit (Sigma_H : Real;
                   Sigma_V : Real;
                   W       : Real;
                   H       : Real) return Real;

   --  Convert an angular sigma (rad) at the muzzle to a linear sigma at
   --  the target plane (m).
   function Linear_Sigma (Angular : Real; Range_M : Real) return Real;

end Ictaris.Hit_Prob;
