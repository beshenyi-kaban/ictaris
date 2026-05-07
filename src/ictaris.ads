--  Ictaris -- ground-vehicle fire-control library
--
--  Root package. The hierarchy is intentionally flat: each child package
--  encapsulates a single FCS subsystem (ammo library, ballistics, etc.).
--  All public types are defined in Ictaris.Types so that child packages can
--  use one another without circular withs.
package Ictaris is
   pragma Pure;

   Library_Version : constant String := "1.4.2";

end Ictaris;
