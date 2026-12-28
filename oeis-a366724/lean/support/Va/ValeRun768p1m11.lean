import ValePage768p1
namespace A366724.Vale

def hitsValeRun768p1m11 : Ark.Hits := [
  (2753808,1779,768),(2820624,1875,768),(2892048,1971,768),(1516560,2067,768),(2968080,2067,768),
  (3048720,2163,768),(3133968,2259,768),(2347008,2304,768),(3223824,2355,768),(3318288,2451,768),
  (-67803312,2511,768),(3417360,2547,768),(3521040,2643,768),(3629328,2739,768),(3742224,2835,768),
  (4615440,2835,768),(3859728,2931,768),(3981840,3027,768),(5809920,3072,768),(4108560,3123,768),
  (4239888,3219,768),(4375824,3315,768),(-88237632,3348,768),(4516368,3411,768),(4661520,3507,768),
  (-87981360,3527,768),(4811280,3603,768),(8893968,3603,768),(-12479232,3648,768),(23645184,3648,768),
  (4965648,3699,768),(5124624,3795,768),(10452480,3840,768),(5288208,3891,768),(5456400,3987,768),
  (5629200,4083,768),(5806608,4179,768),(5988624,4275,768)
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m11j0 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m11 stored768p1) 1724 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m11j1 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m11 stored768p1) 2247 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m11j2 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m11 stored768p1) 2770 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m11j3 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m11 stored768p1) 3293 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m11j4 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m11 stored768p1) 3816 523=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun768p1m11j0
#print axioms A366724.Vale.checkedValeRun768p1m11j1
#print axioms A366724.Vale.checkedValeRun768p1m11j2
#print axioms A366724.Vale.checkedValeRun768p1m11j3
#print axioms A366724.Vale.checkedValeRun768p1m11j4
