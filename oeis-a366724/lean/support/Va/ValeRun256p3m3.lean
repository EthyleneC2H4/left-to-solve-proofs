import ValePage256p3
namespace A366724.Vale

def hitsValeRun256p3m3 : Ark.Hits := [
  (2797840,-973,768),(2775568,-941,768),(2753808,-909,768),(2732560,-877,768),(2711824,-845,768),
  (2691600,-813,768),(2671888,-781,768),(291840,-768,768),(246544,-749,768),(2652688,-749,768),
  (2634000,-717,768),(2615824,-685,768),(2598160,-653,768),(2581008,-621,768),(-257792,-512,768),
  (-293360,-493,768),(-22184112,-321,768),(-676352,-256,768),(-702192,-237,768),(-44164752,-187,768),
  (-26049072,23,768),(-59520576,36,768),(-31984896,176,768),(-58895472,203,768),(-60247280,531,768),
  (-24818480,663,768),(-37417904,687,768),(-52253184,960,768),(-46318640,1367,768),(-28056576,1584,768)
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun256p3m3j0 : Ark.batch (row 59260500 256 768 hitsValeRun256p3m3 stored256p3) (-1000) 362=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun256p3m3j1 : Ark.batch (row 59260500 256 768 hitsValeRun256p3m3 stored256p3) (-638) 362=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun256p3m3j2 : Ark.batch (row 59260500 256 768 hitsValeRun256p3m3 stored256p3) (-276) 362=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun256p3m3j3 : Ark.batch (row 59260500 256 768 hitsValeRun256p3m3 stored256p3) 86 362=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun256p3m3j4 : Ark.batch (row 59260500 256 768 hitsValeRun256p3m3 stored256p3) 448 362=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun256p3m3j5 : Ark.batch (row 59260500 256 768 hitsValeRun256p3m3 stored256p3) 810 362=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun256p3m3j6 : Ark.batch (row 59260500 256 768 hitsValeRun256p3m3 stored256p3) 1172 362=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun256p3m3j7 : Ark.batch (row 59260500 256 768 hitsValeRun256p3m3 stored256p3) 1534 362=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun256p3m3j0
#print axioms A366724.Vale.checkedValeRun256p3m3j1
#print axioms A366724.Vale.checkedValeRun256p3m3j2
#print axioms A366724.Vale.checkedValeRun256p3m3j3
#print axioms A366724.Vale.checkedValeRun256p3m3j4
#print axioms A366724.Vale.checkedValeRun256p3m3j5
#print axioms A366724.Vale.checkedValeRun256p3m3j6
#print axioms A366724.Vale.checkedValeRun256p3m3j7
