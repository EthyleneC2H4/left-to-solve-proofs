import PairSecond

namespace A366724.Pair
section
set_option maxRecDepth 80000
set_option maxHeartbeats 50000000

theorem rule_3_1_7_1_0 : First 3 1 7 :=
  first_close (data:=[
      (1,0,[(19,3,1,3,1),(43,6,1,2,1),(13,12,1,2,1),(181,12,1,1,1),(73,24,1,2,1)]) ])
    (by decide +kernel)

theorem rule_3_1_7_1_1 : Second 3 1 7 :=
  right_close (data:=[
      (0,1,[(7,1,1,1,1)]),
      (0,224443,[(7,1,1,1,1)]),
      (0,2,[(7,1,1,1,1)]),
      (0,448886,[(7,1,1,1,1)]) ])
    (by decide +kernel)

end
end A366724.Pair
#print axioms A366724.Pair.rule_3_1_7_1_0
#print axioms A366724.Pair.rule_3_1_7_1_1
