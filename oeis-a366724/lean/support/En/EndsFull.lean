import EndsPart00
import EndsPart01
import EndsPart02
import EndsPart03
import EndsPart04
import EndsPart05
import EndsPart06
import EndsPart07
import EndsPart08
import EndsPart09
import EndsPart10
import EndsPart11
import EndsPart12
import EndsPart13
import EndsPart14
import EndsPart15
import EndsPart16
import EndsPart17
import EndsPart18
import EndsPart19
import EndsPart20
import EndsPart21
import EndsPart22
import EndsPart23
import EndsPart24
import EndsPart25
import EndsPart26
import EndsPart27
import EndsPart28
import EndsPart29
import EndsPart30
import EndsPart31

namespace A366724.LastFour
theorem fullCheck : Safe 1 5001 :=
  (glue
    (glue
    (glue
    (glue
    (glue range1to483 range483to756)
    (glue range756to976 range976to1161))
    (glue
    (glue range1161to1328 range1328to1475)
    (glue range1475to1619 range1619to1756)))
    (glue
    (glue
    (glue range1756to1877 range1877to1997)
    (glue range1997to2117 range2117to2237))
    (glue
    (glue range2237to2357 range2357to2476)
    (glue range2476to2592 range2592to2696))))
    (glue
    (glue
    (glue
    (glue range2696to2793 range2793to2889)
    (glue range2889to2986 range2986to3083))
    (glue
    (glue range3083to3193 range3193to3312)
    (glue range3312to3432 range3432to3552)))
    (glue
    (glue
    (glue range3552to3672 range3672to3792)
    (glue range3792to3918 range3918to4062))
    (glue
    (glue range4062to4213 range4213to4390)
    (glue range4390to4619 range4619to5001)))))
end A366724.LastFour
#check @A366724.LastFour.fullCheck
#print axioms A366724.LastFour.fullCheck
