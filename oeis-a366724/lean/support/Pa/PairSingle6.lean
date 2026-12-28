import PairSecond

namespace A366724.Pair
section
set_option maxRecDepth 80000
set_option maxHeartbeats 50000000

theorem rule_3_10_13_1_0 : First 3 10 13 :=
  first_close (data:=[
      (1,0,[(61,3,1,3,1),(157,6,1,2,1),(5,4,1,2,1)]) ])
    (by decide +kernel)

theorem rule_3_10_13_1_1 : Second 3 10 13 :=
  right_close (data:=[
      (0,1,[(4,1,1,1,1)]),
      (0,224443,[(17,1,4,1,4),(25,1,20,1,5),(31,1,30,1,3),(61,1,3,1,1)]),
      (0,2,[(17,1,4,1,4),(5,1,4,1,1)]),
      (0,448886,[(7,1,2,1,2)]),
      (0,5,[(4,1,1,1,1)]),
      (0,1122215,[(7,1,2,1,2)]),
      (0,10,[(7,1,2,1,2)]),
      (0,2244430,[(61,1,3,1,3),(157,1,6,1,2),(25,1,20,1,10)]) ])
    (by decide +kernel)

end
end A366724.Pair
#print axioms A366724.Pair.rule_3_10_13_1_0
#print axioms A366724.Pair.rule_3_10_13_1_1
