import PairSecond

namespace A366724.Pair
section
set_option maxRecDepth 80000
set_option maxHeartbeats 50000000

theorem rule_2_1_5_1_0 : First 2 1 5 :=
  first_close (data:=[
      (1,0,[(31,3,1,3,1),(19,9,1,3,1)]),
      (2,0,[(13,4,1,4,1),(7,6,1,3,1),(31,3,1,1,1)]) ])
    (by decide +kernel)

theorem rule_2_1_5_1_1 : Second 2 1 5 :=
  right_close (data:=[
      (0,1,[(4,1,1,1,1)]),
      (0,224443,[(13,1,4,1,4)]),
      (0,2,[(4,1,1,1,1)]),
      (0,448886,[(4,1,1,1,1)]),
      (0,4,[(31,1,3,1,3),(7,1,6,1,2)]),
      (0,897772,[(13,1,4,1,4),(17,1,16,1,4),(7,1,6,1,3),(31,1,3,1,1),(19,1,9,1,3),(11,1,5,1,5),
        (71,1,5,1,1),(61,1,30,1,1)]) ])
    (by decide +kernel)

end
end A366724.Pair
#print axioms A366724.Pair.rule_2_1_5_1_0
#print axioms A366724.Pair.rule_2_1_5_1_1
