import OpenB1350
import OpenB1630
import OpenB1850
import OpenB2060
import OpenB2310
import OpenB2720
import OpenB3380
import OpenB5100
import OpenB10000
import OpenB21000
import OpenB32000
import OpenB180000
import OpenB380000
import OpenB580000
import OpenB780000
import OpenB980000
import OpenB1150000
namespace A366724.Opening
theorem through : RangeOK 1350 1250000 :=
  (merge (merge (merge (merge origin1350 origin1630) (merge origin1850 origin2060)) (merge (merge origin2310 origin2720) (merge origin3380 origin5100))) (merge (merge (merge origin10000 origin21000) (merge origin32000 origin180000)) (merge (merge origin380000 origin580000) (merge origin780000 (merge origin980000 origin1150000)))))
end A366724.Opening
#print axioms A366724.Opening.through
