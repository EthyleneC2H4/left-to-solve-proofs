import ValePage192p4
namespace A366724.Vale

def hitsValeRun192p4m2 : Ark.Hits := [
  (-22184112,-321,768),(-44164752,-187,768),(-26049072,23,768),(-59520576,36,768),(-31984896,176,768),
  (-58895472,203,768),(-52757184,420,768),(-52253184,960,768),(-35570496,960,768),(-28056576,1584,768)
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun192p4m2j0 : Ark.batch (row 48918500 192 768 hitsValeRun192p4m2 stored192p4) (-326) 329=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun192p4m2j1 : Ark.batch (row 48918500 192 768 hitsValeRun192p4m2 stored192p4) 3 329=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun192p4m2j2 : Ark.batch (row 48918500 192 768 hitsValeRun192p4m2 stored192p4) 332 329=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun192p4m2j3 : Ark.batch (row 48918500 192 768 hitsValeRun192p4m2 stored192p4) 661 329=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun192p4m2j4 : Ark.batch (row 48918500 192 768 hitsValeRun192p4m2 stored192p4) 990 329=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun192p4m2j5 : Ark.batch (row 48918500 192 768 hitsValeRun192p4m2 stored192p4) 1319 329=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun192p4m2j6 : Ark.batch (row 48918500 192 768 hitsValeRun192p4m2 stored192p4) 1648 329=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun192p4m2j7 : Ark.batch (row 48918500 192 768 hitsValeRun192p4m2 stored192p4) 1977 329=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun192p4m2j8 : Ark.batch (row 48918500 192 768 hitsValeRun192p4m2 stored192p4) 2306 329=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun192p4m2j0
#print axioms A366724.Vale.checkedValeRun192p4m2j1
#print axioms A366724.Vale.checkedValeRun192p4m2j2
#print axioms A366724.Vale.checkedValeRun192p4m2j3
#print axioms A366724.Vale.checkedValeRun192p4m2j4
#print axioms A366724.Vale.checkedValeRun192p4m2j5
#print axioms A366724.Vale.checkedValeRun192p4m2j6
#print axioms A366724.Vale.checkedValeRun192p4m2j7
#print axioms A366724.Vale.checkedValeRun192p4m2j8
