import ValePage768p1
namespace A366724.Vale

def hitsValeRun768p1m10 : Ark.Hits := [
  (2691600,-813,768),(291840,-768,768),(2634000,-717,768),(17723184,-679,768),(2581008,-621,768),
  (2532624,-525,768),(2488848,-429,768),(2449680,-333,768),(-22184112,-321,768),(-702192,-237,768),
  (2415120,-237,768),(-44164752,-187,768),(55553136,-187,768),(2385168,-141,768),(2359824,-45,768),
  (-963840,0,768),(-26049072,23,768),(-59520576,36,768),(2339088,51,768),(2322960,147,768),
  (-31984896,176,768),(-58895472,203,768),(2311440,243,768),(2304528,339,768),(-3302832,399,768),
  (2302224,435,768),(-1142256,531,768),(2304528,531,768),(2311440,627,768),(2322960,723,768),
  (-1039872,768,768),(2339088,819,768),(2359824,915,768),(-52253184,960,768),(2385168,1011,768),
  (2415120,1107,768),(2449680,1203,768),(-402672,1299,768),(2488848,1299,768),(2532624,1395,768),
  (2581008,1491,768),(63744,1536,768),(-28056576,1584,768),(2634000,1587,768),(2691600,1683,768),
  (7784976,1715,768)
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m10j0 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m10 stored768p1) (-891) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m10j1 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m10 stored768p1) (-368) 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m10j2 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m10 stored768p1) 155 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m10j3 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m10 stored768p1) 678 523=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedValeRun768p1m10j4 : Ark.batch (row 123266800 768 768 hitsValeRun768p1m10 stored768p1) 1201 523=true := by decide +kernel

end A366724.Vale
#print axioms A366724.Vale.checkedValeRun768p1m10j0
#print axioms A366724.Vale.checkedValeRun768p1m10j1
#print axioms A366724.Vale.checkedValeRun768p1m10j2
#print axioms A366724.Vale.checkedValeRun768p1m10j3
#print axioms A366724.Vale.checkedValeRun768p1m10j4
