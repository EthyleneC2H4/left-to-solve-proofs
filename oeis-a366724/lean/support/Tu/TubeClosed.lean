import TubeU2V1Full
import TubeU2V3Full
import TubeU2V5Full
import TubeU2V7Full
import TubeU3V1Full
import TubeU3V2Full
import TubeU3V4Full
import TubeU3V5Full
import TubeU3V7Full
import TubeU3V8Full
import TubeU3V10Full
import TubeU3V11Full
import TubeU4V1Full
import TubeU4V3Full
import TubeU4V5Full
import TubeU4V7Full
import TubeU4V9Full
import TubeU4V11Full
import TubeU4V13Full
import TubeU4V15Full
import TubeU4V17Full
import TubeU5V1Full
import TubeU5V2Full
import TubeU5V3Full
import TubeU5V4Full
import TubeU5V6Full
import TubeU5V7Full
import TubeU5V8Full
import TubeU5V9Full
import TubeU5V11Full
import TubeU5V12Full
import TubeU5V13Full
import TubeU5V14Full
import TubeU5V16Full
import TubeU5V17Full
import TubeU5V18Full
import TubeU5V19Full
import TubeU5V21Full
import TubeAll
namespace A366724.Tube

set_option maxRecDepth 6000 in
theorem complete : Each slopes := by
  unfold slopes
  apply cons (p:=(2,1)) U2V1.wide
  apply cons (p:=(2,3)) U2V3.wide
  apply cons (p:=(2,5)) U2V5.wide
  apply cons (p:=(2,7)) U2V7.wide
  apply cons (p:=(3,1)) U3V1.wide
  apply cons (p:=(3,2)) U3V2.wide
  apply cons (p:=(3,4)) U3V4.wide
  apply cons (p:=(3,5)) U3V5.wide
  apply cons (p:=(3,7)) U3V7.wide
  apply cons (p:=(3,8)) U3V8.wide
  apply cons (p:=(3,10)) U3V10.wide
  apply cons (p:=(3,11)) U3V11.wide
  apply cons (p:=(4,1)) U4V1.wide
  apply cons (p:=(4,3)) U4V3.wide
  apply cons (p:=(4,5)) U4V5.wide
  apply cons (p:=(4,7)) U4V7.wide
  apply cons (p:=(4,9)) U4V9.wide
  apply cons (p:=(4,11)) U4V11.wide
  apply cons (p:=(4,13)) U4V13.wide
  apply cons (p:=(4,15)) U4V15.wide
  apply cons (p:=(4,17)) U4V17.wide
  apply cons (p:=(5,1)) U5V1.wide
  apply cons (p:=(5,2)) U5V2.wide
  apply cons (p:=(5,3)) U5V3.wide
  apply cons (p:=(5,4)) U5V4.wide
  apply cons (p:=(5,6)) U5V6.wide
  apply cons (p:=(5,7)) U5V7.wide
  apply cons (p:=(5,8)) U5V8.wide
  apply cons (p:=(5,9)) U5V9.wide
  apply cons (p:=(5,11)) U5V11.wide
  apply cons (p:=(5,12)) U5V12.wide
  apply cons (p:=(5,13)) U5V13.wide
  apply cons (p:=(5,14)) U5V14.wide
  apply cons (p:=(5,16)) U5V16.wide
  apply cons (p:=(5,17)) U5V17.wide
  apply cons (p:=(5,18)) U5V18.wide
  apply cons (p:=(5,19)) U5V19.wide
  apply cons (p:=(5,21)) U5V21.wide
  exact empty

end A366724.Tube
#print axioms A366724.Tube.complete

