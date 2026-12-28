import PairDouble

namespace A366724.Pair
section
set_option maxRecDepth 80000
set_option maxHeartbeats 50000000

theorem rule_12_5_17_29 : Double 12 5 17 29 :=
  both (data:=[
      (1,1,[(2,1,1,1,1)]),
      (1,2,[(5,4,2,4,2)]),
      (1,5,[(2,1,1,1,1)]),
      (1,10,[(7,6,1,6,1)]) ])
    (by decide +kernel)

theorem rule_12_5_29_17 : Double 12 5 29 17 :=
  both (data:=[
      (1,1,[(2,1,1,1,1)]),
      (1,2,[(5,2,4,2,4)]),
      (1,5,[(2,1,1,1,1)]),
      (1,10,[(5,2,4,2,4)]) ])
    (by decide +kernel)

theorem rule_12_7_19_31 : Double 12 7 19 31 :=
  both (data:=[
      (1,1,[(2,1,1,1,1)]),
      (1,2,[(5,2,1,2,1)]),
      (1,7,[(2,1,1,1,1)]),
      (1,14,[(5,2,1,2,1)]) ])
    (by decide +kernel)

theorem rule_12_7_31_19 : Double 12 7 31 19 :=
  both (data:=[
      (1,1,[(2,1,1,1,1)]),
      (1,2,[(5,1,2,1,2)]),
      (1,7,[(2,1,1,1,1)]),
      (1,14,[(5,1,2,1,2)]) ])
    (by decide +kernel)

theorem rule_12_13_5_37 : Double 12 13 5 37 :=
  both (data:=[
      (1,1,[(2,1,1,1,1)]),
      (1,2,[(11,5,5,5,5)]),
      (1,13,[(2,1,1,1,1)]),
      (1,26,[(5,1,4,1,4),(19,9,2,9,1)]) ])
    (by decide +kernel)

theorem rule_12_13_37_5 : Double 12 13 37 5 :=
  both (data:=[
      (1,1,[(2,1,1,1,1)]),
      (1,2,[(9,1,6,1,6),(7,3,6,3,1)]),
      (1,13,[(2,1,1,1,1)]),
      (1,26,[(9,1,6,1,6),(7,3,6,3,1),(27,3,18,1,3),(19,2,9,2,1),(13,12,4,2,2)]) ])
    (by decide +kernel)

theorem rule_12_17_29_41 : Double 12 17 29 41 :=
  both (data:=[
      (1,1,[(2,1,1,1,1)]),
      (1,2,[(5,2,1,2,1)]),
      (1,17,[(2,1,1,1,1)]),
      (1,34,[(5,2,1,2,1)]) ])
    (by decide +kernel)

theorem rule_12_17_41_29 : Double 12 17 41 29 :=
  both (data:=[
      (1,1,[(2,1,1,1,1)]),
      (1,2,[(5,1,2,1,2)]),
      (1,17,[(2,1,1,1,1)]),
      (1,34,[(5,1,2,1,2)]) ])
    (by decide +kernel)

theorem rule_12_19_31_43 : Double 12 19 31 43 :=
  both (data:=[
      (1,1,[(2,1,1,1,1)]),
      (1,2,[(5,1,4,1,4),(13,4,6,4,3),(7,6,1,3,1),(9,3,3,1,1)]),
      (1,19,[(2,1,1,1,1)]),
      (1,38,[(7,6,1,6,1)]) ])
    (by decide +kernel)

theorem rule_12_19_43_31 : Double 12 19 43 31 :=
  both (data:=[
      (1,1,[(2,1,1,1,1)]),
      (1,2,[(5,4,1,4,1)]),
      (1,19,[(2,1,1,1,1)]),
      (1,38,[(11,2,5,2,5)]) ])
    (by decide +kernel)

theorem rule_12_25_7_37 : Double 12 25 7 37 :=
  both (data:=[
      (1,1,[(2,1,1,1,1)]),
      (1,2,[(5,4,4,4,4)]),
      (1,5,[(2,1,1,1,1)]),
      (1,10,[(16,2,4,2,4)]),
      (1,25,[(2,1,1,1,1)]),
      (1,50,[(7,1,3,1,3)]) ])
    (by decide +kernel)

theorem rule_12_25_37_7 : Double 12 25 37 7 :=
  both (data:=[
      (1,1,[(2,1,1,1,1)]),
      (1,2,[(5,4,4,4,4)]),
      (1,5,[(2,1,1,1,1)]),
      (1,10,[(7,3,1,3,1)]),
      (1,25,[(2,1,1,1,1)]),
      (1,50,[(7,3,1,3,1)]) ])
    (by decide +kernel)

theorem rule_12_29_41_53 : Double 12 29 41 53 :=
  both (data:=[
      (1,1,[(2,1,1,1,1)]),
      (1,2,[(7,2,3,2,3),(13,12,1,6,1)]),
      (1,29,[(2,1,1,1,1)]),
      (1,58,[(7,2,3,2,3),(13,12,1,6,1)]) ])
    (by decide +kernel)

theorem rule_12_29_53_41 : Double 12 29 53 41 :=
  both (data:=[
      (1,1,[(2,1,1,1,1)]),
      (1,2,[(5,4,1,4,1)]),
      (1,29,[(2,1,1,1,1)]),
      (1,58,[(7,3,2,3,2),(13,1,12,1,6),(9,2,6,2,1)]) ])
    (by decide +kernel)

theorem rule_12_35_47_59 : Double 12 35 47 59 :=
  both (data:=[
      (1,1,[(2,1,1,1,1)]),
      (1,2,[(5,4,2,4,2)]),
      (1,5,[(2,1,1,1,1)]),
      (1,7,[(2,1,1,1,1)]),
      (1,10,[(7,6,6,6,6)]),
      (1,14,[(5,4,2,4,2)]),
      (1,35,[(2,1,1,1,1)]),
      (1,70,[(5,4,2,4,2),(17,4,8,1,4)]) ])
    (by decide +kernel)

theorem rule_12_35_59_47 : Double 12 35 59 47 :=
  both (data:=[
      (1,1,[(2,1,1,1,1)]),
      (1,2,[(5,2,4,2,4)]),
      (1,5,[(2,1,1,1,1)]),
      (1,7,[(2,1,1,1,1)]),
      (1,10,[(5,2,4,2,4)]),
      (1,14,[(5,2,4,2,4)]),
      (1,35,[(2,1,1,1,1)]),
      (1,70,[(5,2,4,2,4)]) ])
    (by decide +kernel)

theorem rule_12_37_7_61 : Double 12 37 7 61 :=
  both (data:=[
      (1,1,[(2,1,1,1,1)]),
      (1,2,[(5,4,1,4,1)]),
      (1,37,[(2,1,1,1,1)]),
      (1,74,[(5,4,1,4,1)]) ])
    (by decide +kernel)

theorem rule_12_37_61_7 : Double 12 37 61 7 :=
  both (data:=[
      (1,1,[(2,1,1,1,1)]),
      (1,2,[(5,1,4,1,4)]),
      (1,37,[(2,1,1,1,1)]),
      (1,74,[(5,1,4,1,4)]) ])
    (by decide +kernel)

theorem rule_12_47_59_71 : Double 12 47 59 71 :=
  both (data:=[
      (1,1,[(2,1,1,1,1)]),
      (1,2,[(5,2,1,2,1)]),
      (1,47,[(2,1,1,1,1)]),
      (1,94,[(5,2,1,2,1)]) ])
    (by decide +kernel)

theorem rule_12_47_71_59 : Double 12 47 71 59 :=
  both (data:=[
      (1,1,[(2,1,1,1,1)]),
      (1,2,[(5,1,2,1,2)]),
      (1,47,[(2,1,1,1,1)]),
      (1,94,[(5,1,2,1,2)]) ])
    (by decide +kernel)

theorem rule_12_49_61_73 : Double 12 49 61 73 :=
  both (data:=[
      (1,1,[(2,1,1,1,1)]),
      (1,2,[(7,6,6,6,6)]),
      (1,7,[(2,1,1,1,1)]),
      (1,14,[(5,1,4,1,4),(9,3,1,3,1),(7,6,6,2,3)]),
      (1,49,[(2,1,1,1,1)]),
      (1,98,[(5,1,4,1,4),(9,3,1,3,1),(13,3,4,1,1)]) ])
    (by decide +kernel)

theorem rule_12_49_73_61 : Double 12 49 73 61 :=
  both (data:=[
      (1,1,[(2,1,1,1,1)]),
      (1,2,[(5,4,1,4,1)]),
      (1,7,[(2,1,1,1,1)]),
      (1,14,[(5,4,1,4,1)]),
      (1,49,[(2,1,1,1,1)]),
      (1,98,[(13,4,3,4,3)]) ])
    (by decide +kernel)

theorem rule_13_11_13_37 : Double 13 11 13 37 :=
  both (data:=[
      (1,1,[(2,1,1,1,1)]),
      (1,11,[(2,1,1,1,1)]) ])
    (by decide +kernel)

theorem rule_13_11_37_13 : Double 13 11 37 13 :=
  both (data:=[
      (1,1,[(2,1,1,1,1)]),
      (1,11,[(2,1,1,1,1)]) ])
    (by decide +kernel)

theorem rule_17_7_17_41 : Double 17 7 17 41 :=
  both (data:=[
      (1,1,[(2,1,1,1,1)]),
      (1,7,[(2,1,1,1,1)]) ])
    (by decide +kernel)

theorem rule_17_7_41_17 : Double 17 7 41 17 :=
  both (data:=[
      (1,1,[(2,1,1,1,1)]),
      (1,7,[(2,1,1,1,1)]) ])
    (by decide +kernel)

theorem rule_17_14_17_31 : Double 17 14 17 31 :=
  both (data:=[
      (1,1,[(2,1,1,1,1)]),
      (1,7,[(2,1,1,1,1)]) ])
    (by decide +kernel)

theorem rule_17_14_31_17 : Double 17 14 31 17 :=
  both (data:=[
      (1,1,[(2,1,1,1,1)]),
      (1,7,[(2,1,1,1,1)]) ])
    (by decide +kernel)

theorem rule_19_5_19_43 : Double 19 5 19 43 :=
  both (data:=[
      (1,1,[(2,1,1,1,1)]),
      (1,5,[(2,1,1,1,1)]) ])
    (by decide +kernel)

theorem rule_19_5_43_19 : Double 19 5 43 19 :=
  both (data:=[
      (1,1,[(2,1,1,1,1)]),
      (1,5,[(2,1,1,1,1)]) ])
    (by decide +kernel)

theorem rule_19_10_19_29 : Double 19 10 19 29 :=
  both (data:=[
      (1,1,[(2,1,1,1,1)]),
      (1,5,[(2,1,1,1,1)]) ])
    (by decide +kernel)

theorem rule_19_10_29_19 : Double 19 10 29 19 :=
  both (data:=[
      (1,1,[(2,1,1,1,1)]),
      (1,5,[(2,1,1,1,1)]) ])
    (by decide +kernel)

theorem rule_23_1_23_47 : Double 23 1 23 47 :=
  both (data:=[
      (1,1,[(2,1,1,1,1)]) ])
    (by decide +kernel)

theorem rule_23_1_47_23 : Double 23 1 47 23 :=
  both (data:=[
      (1,1,[(2,1,1,1,1)]) ])
    (by decide +kernel)

theorem rule_23_2_5_23 : Double 23 2 5 23 :=
  both (data:=[
      (1,1,[(2,1,1,1,1)]) ])
    (by decide +kernel)

theorem rule_23_2_23_5 : Double 23 2 23 5 :=
  both (data:=[
      (1,1,[(2,1,1,1,1)]) ])
    (by decide +kernel)

end
end A366724.Pair
#print axioms A366724.Pair.rule_12_5_17_29
#print axioms A366724.Pair.rule_12_5_29_17
#print axioms A366724.Pair.rule_12_7_19_31
#print axioms A366724.Pair.rule_12_7_31_19
#print axioms A366724.Pair.rule_12_13_5_37
#print axioms A366724.Pair.rule_12_13_37_5
#print axioms A366724.Pair.rule_12_17_29_41
#print axioms A366724.Pair.rule_12_17_41_29
#print axioms A366724.Pair.rule_12_19_31_43
#print axioms A366724.Pair.rule_12_19_43_31
#print axioms A366724.Pair.rule_12_25_7_37
#print axioms A366724.Pair.rule_12_25_37_7
#print axioms A366724.Pair.rule_12_29_41_53
#print axioms A366724.Pair.rule_12_29_53_41
#print axioms A366724.Pair.rule_12_35_47_59
#print axioms A366724.Pair.rule_12_35_59_47
#print axioms A366724.Pair.rule_12_37_7_61
#print axioms A366724.Pair.rule_12_37_61_7
#print axioms A366724.Pair.rule_12_47_59_71
#print axioms A366724.Pair.rule_12_47_71_59
#print axioms A366724.Pair.rule_12_49_61_73
#print axioms A366724.Pair.rule_12_49_73_61
#print axioms A366724.Pair.rule_13_11_13_37
#print axioms A366724.Pair.rule_13_11_37_13
#print axioms A366724.Pair.rule_17_7_17_41
#print axioms A366724.Pair.rule_17_7_41_17
#print axioms A366724.Pair.rule_17_14_17_31
#print axioms A366724.Pair.rule_17_14_31_17
#print axioms A366724.Pair.rule_19_5_19_43
#print axioms A366724.Pair.rule_19_5_43_19
#print axioms A366724.Pair.rule_19_10_19_29
#print axioms A366724.Pair.rule_19_10_29_19
#print axioms A366724.Pair.rule_23_1_23_47
#print axioms A366724.Pair.rule_23_1_47_23
#print axioms A366724.Pair.rule_23_2_5_23
#print axioms A366724.Pair.rule_23_2_23_5
