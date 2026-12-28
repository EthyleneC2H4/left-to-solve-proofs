import Brace6x7Row000
import Brace6x7Row001
import Brace6x7Row002
import Brace6x7Row010
import Brace6x7Row011
import Brace6x7Row012
import Brace6x7Row020
import Brace6x7Row021
import Brace6x7Row022
import Brace6x7Row100
import Brace6x7Row101
import Brace6x7Row102
import Brace6x7Row110
import Brace6x7Row111
import Brace6x7Row112
import Brace6x7Row120
import Brace6x7Row121
import Brace6x7Row122
import Brace6x7Row200
import Brace6x7Row201
import Brace6x7Row202
import Brace6x7Row210
import Brace6x7Row211
import Brace6x7Row212
import Brace6x7Row220
import Brace6x7Row221
import Brace6x7Row222
namespace A366724.Brace.Run6x7
set_option maxRecDepth 20000 in
set_option maxHeartbeats 3000000 in
theorem supported : Full B 6 7 := by
  apply cover base
  intro a b c t
  have i := a.isLt;have j := b.isLt;have k := c.isLt;have m := t.isLt
  rcases a with ⟨a,ha⟩;rcases b with ⟨b,hb⟩;rcases c with ⟨c,hc⟩;rcases t with ⟨t,ht⟩
  interval_cases a <;> interval_cases b <;> interval_cases c <;> interval_cases t
  · exact t0000
  · exact t0001
  · exact t0002
  · exact t0010
  · exact t0011
  · exact t0012
  · exact t0020
  · exact t0021
  · exact t0022
  · exact t0100
  · exact t0101
  · exact t0102
  · exact t0110
  · exact t0111
  · exact t0112
  · exact t0120
  · exact t0121
  · exact t0122
  · exact t0200
  · exact t0201
  · exact t0202
  · exact t0210
  · exact t0211
  · exact t0212
  · exact t0220
  · exact t0221
  · exact t0222
  · exact t1000
  · exact t1001
  · exact t1002
  · exact t1010
  · exact t1011
  · exact t1012
  · exact t1020
  · exact t1021
  · exact t1022
  · exact t1100
  · exact t1101
  · exact t1102
  · exact t1110
  · exact t1111
  · exact t1112
  · exact t1120
  · exact t1121
  · exact t1122
  · exact t1200
  · exact t1201
  · exact t1202
  · exact t1210
  · exact t1211
  · exact t1212
  · exact t1220
  · exact t1221
  · exact t1222
  · exact t2000
  · exact t2001
  · exact t2002
  · exact t2010
  · exact t2011
  · exact t2012
  · exact t2020
  · exact t2021
  · exact t2022
  · exact t2100
  · exact t2101
  · exact t2102
  · exact t2110
  · exact t2111
  · exact t2112
  · exact t2120
  · exact t2121
  · exact t2122
  · exact t2200
  · exact t2201
  · exact t2202
  · exact t2210
  · exact t2211
  · exact t2212
  · exact t2220
  · exact t2221
  · exact t2222
end A366724.Brace.Run6x7
#print axioms A366724.Brace.Run6x7.supported
